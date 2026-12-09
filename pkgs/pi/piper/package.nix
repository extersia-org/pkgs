{
  lib,
  tailwindcss_4,
  buildGoLatestModule,
  fetchFromGitHub,
  nix-update-script,
}:
buildGoLatestModule {
  pname = "piper";
  version = "0.3.1-unstable-2026-12-07";

  src = fetchFromGitHub {
    owner = "teal-fm";
    repo = "piper";
    rev = "de4fd2b92ac5c60ed9485ef5329ddeb75e3a097b";
    hash = "sha256-FLo1u1Pxtg+ellbYimngRuZ4efcooPrBqFP5G52a10Y=";
  };

  postPatch = ''
    if ! patch --force --reverse --silent --dry-run -p1 < ${./share-oauth-session.patch} >/dev/null 2>&1; then
      patch --force --forward -p1 < ${./share-oauth-session.patch}
    fi
  '';

  vendorHash = "sha256-uMDAPGy+C050sBYY2HAABYv4/sF06253p3jITFS44Wc=";

  nativeBuildInputs = [
    tailwindcss_4
  ];

  subPackages = [ "cmd" ];

  ldflags = [ "-s" ];

  env.CGO_ENABLED = 1;

  postBuild = ''
    cp -r ./pages/templates $out/
    cp -r ./pages/static $out/

    tailwindcss -i $out/static/base.css -o $out/static/main.css -m
  '';

  postInstall = ''
    mv $out/bin/cmd $out/bin/piper
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version"
      "branch=HEAD"
    ];
  };

  meta = {
    description = "Scrobbler for teal.fm";
    homepage = "https://github.com/teal-fm/piper";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ isabelroses ];
    mainProgram = "piper";
  };
}
