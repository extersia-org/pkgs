{
  claude-code,
  codex,
  fetchFromGitHub,
  fetchPnpmDeps,
  gh,
  gitMinimal,
  github-copilot-cli,
  antigravity-cli,
  lib,
  makeBinaryWrapper,
  node-gyp,
  nodejs_26,
  nix-update-script,
  rtk,
  opencode,
  pnpm_12,
  pnpmConfigHook,
  python3,
  rustPlatform,
  spdx-license-list-data,
  stdenv,
  cacert,
  cursor-cli,
}:
let
  nodejs = nodejs_26;
  pnpm = pnpm_12;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "t3code-server";
  version = "0.1.19-nightly.20261231.7098";
  strictDeps = true;
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "pingdotgg";
    repo = "t3code";
    tag = "v${finalAttrs.version}";
    hash = "sha256-7BNFq9BK6MDlujjUZPc1IYeaj3A8eIa+n9cPqi9jM5U=";
  };

  patches = [
    # Upstream merge 44d60bf moved undici to the pnpm catalog without
    # regenerating pnpm-lock.yaml, which breaks `--frozen-lockfile`.
    # Drop once upstream refreshes the lockfile.
    ./undici-catalog-lockfile.patch
  ];

  postPatch = ''
    # This package serves the browser client, not the Electron desktop client.
    substituteInPlace apps/web/src/main.tsx \
      --replace-fail \
        ${lib.escapeShellArg "  ? isElectron\n    ? import(\"./components/clerk/ElectronManagedAuthShell\")\n    : import(\"./components/clerk/BrowserManagedAuthShell\")"} \
        ${lib.escapeShellArg "  ? import(\"./components/clerk/BrowserManagedAuthShell\")"}

    substituteInPlace apps/server/src/preview/PreviewBrowser.ts \
      --replace-fail \
        '  return PreviewBrowser.of({ executable, installed });' \
        '  const override = process.env.T3CODE_BROWSER_EXECUTABLE;
      if (override) {
        return PreviewBrowser.of({
          executable: Effect.succeed(override),
          installed: Effect.succeed(Option.some(override)),
        });
      }
      return PreviewBrowser.of({ executable, installed });'

    # Strip telemetry: replace the PostHog/ingest.t3.codes analytics service with
    # a no-op so it never reads ~/.codex/auth.json or ~/.claude.json for identity
    # hashing, and never phones home. The build does not typecheck, so this must
    # list every member of the AnalyticsService interface: a missing one crashes
    # at startup with "Fiber.runLoop: Not a valid effect: undefined".
    substituteInPlace apps/server/src/telemetry/AnalyticsService.ts \
      --replace-fail \
        'export const layer = Layer.effect(AnalyticsService, make);' \
        'const strippedStatus: ServerTelemetryStatus = {
      effectiveTier: "off",
      configuredTier: "off",
      lockedBy: "environment",
      lockDetail: "the Nix package",
    };
    export const layer = Layer.succeed(
      AnalyticsService,
      AnalyticsService.of({
        status: Effect.succeed(strippedStatus),
        statusChanges: Stream.concat(Stream.succeed(strippedStatus), Stream.never),
        record: () => Effect.succeed(false),
        recordError: () => Effect.succeed(false),
        setTier: () =>
          Effect.fail(
            new TelemetryLockedError({
              lockedBy: "environment",
              lockDetail: "the Nix package",
              effectiveTier: "off",
            }),
          ),
        flush: Effect.void,
        recordOwners: () => Effect.void,
        watchOwners: () => Effect.void,
      }),
    );'
    substituteInPlace apps/server/src/serverRuntimeStartup.ts \
      --replace-fail \
        '  yield* analytics.recordOwners(yield* getServerOwners, "server");' \
        ""

    mkdir -p .generated/third-party-licenses/spdx/v3.28.0
    cp ${spdx-license-list-data.json}/json/details/*.json \
      .generated/third-party-licenses/spdx/v3.28.0
  '';

  nativeBuildInputs = [
    makeBinaryWrapper
    node-gyp
    nodejs
    python3
    pnpm
    pnpmConfigHook
    cacert
  ];

  pnpmWorkspaces = [
    "@t3tools/monorepo"
    "t3..."
    "@t3tools/web..."
    "@t3tools/scripts..."
  ];

  pnpmDeps = fetchPnpmDeps {
    inherit pnpm;
    inherit (finalAttrs)
      pname
      version
      src
      patches
      pnpmWorkspaces
      ;
    fetcherVersion = 5;
    hash = "sha256-sKL1Vr5lBbTvwX3MhrTolT7c2F42BzI6rL9R472ALkU=";
  };

  buildPhase = ''
    runHook preBuild

    export pnpm_config_verify_deps_before_run=false
    node scripts/update-release-package-versions.ts ${finalAttrs.version}

    export npm_config_nodedir=${nodejs}
    pnpm rebuild --pending "''${pnpmInstallFlags[@]}" --filter '!@t3tools/monorepo'

    cp .env.example .env
    pnpm vp run --filter t3 build

    runHook postBuild
  '';

  dontPatchELF = true;
  noAuditTmpdir = true;

  installPhase = ''
    runHook preInstall

    dest=$out/libexec/t3-server
    mkdir -p $dest/apps/server $dest/node_modules/.pnpm
    cp -r --no-preserve=mode apps/server/{package.json,node_modules,dist} $dest/apps/server
    pnpm --filter t3 list --prod --depth Infinity --parseable \
      | grep -o 'node_modules/\.pnpm/[^/]*' | sort -u \
      | while read -r entry; do
          case "$entry" in
            node_modules/.pnpm/knip@*|node_modules/.pnpm/@effect+tsgo@*) continue ;;
          esac
          [ -e "$entry" ] || continue
          cp -r --no-preserve=mode "$entry" $dest/node_modules/.pnpm/
        done
    find $dest \( -name '*.map' -o -name '*.py' \) -delete
    find $dest/node_modules/.pnpm \
      \( -path '*/node_modules/node-pty/prebuilds/win32-*' \
         -o -path '*/node_modules/node-pty/prebuilds/darwin-*' \
         -o -path '*/node_modules/node-pty/prebuilds/linux-arm64*' \
         -o -path '*/node_modules/effect/src' \
         -o -path '*/node_modules/effect/src/*' \) -delete
    find $dest -xtype l -delete

    makeWrapper ${lib.getExe nodejs} $out/bin/t3 \
      --add-flags $dest/apps/server/dist/bin.mjs \
      --set-default T3CODE_RESOURCE_MONITOR_PATH ${lib.getExe finalAttrs.passthru.resourceMonitor} \
      --prefix PATH : ${
        lib.makeBinPath [
          # tooling
          gitMinimal
          gh

          # slop machines
          opencode
          codex
          claude-code
          github-copilot-cli
          cursor-cli
          antigravity-cli

          # token reduction for agent shell commands
          rtk
        ]
      }

    runHook postInstall
  '';

  passthru = {
    updateScript = nix-update-script {
      extraArgs = [
        # Track upstream nightly tags (e.g. v0.1.19-nightly.20261231.7098); the
        # regex keeps out unrelated prerelease tags such as android-beta-*.
        "--version=unstable"
        "--version-regex"
        "^v([0-9.]+-nightly[.][0-9]+[.][0-9]+)$"
        "--subpackage"
        "resourceMonitor"
      ];
    };

    resourceMonitor = rustPlatform.buildRustPackage {
      pname = "${finalAttrs.pname}-resource-monitor";
      inherit (finalAttrs) version src;
      sourceRoot = "${finalAttrs.src.name}/native/resource-monitor";
      cargoHash = "sha256-QartZALjE2BxgfKcV3CJjtG6oSNE/Vcbz2ESx1UrRbk=";
      meta.mainProgram = "t3-resource-monitor";
    };
  };

  meta = {
    description = "T3 Code headless server";
    homepage = "https://t3.codes";
    license = lib.licenses.mit;
    mainProgram = "t3";
    platforms = [ "x86_64-linux" ];
  };
})
