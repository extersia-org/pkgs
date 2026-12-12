{
  lib,
  tailwindcss_4,
  buildGoLatestModule,
  fetchFromGitHub,
  nix-update-script,
}:
buildGoLatestModule {
  pname = "piper";
  version = "0.4.0-unstable-2026-12-11";

  src = fetchFromGitHub {
    owner = "teal-fm";
    repo = "piper";
    rev = "bfbec0c6d4fc4a839127018768f19c342272ddd2";
    hash = "sha256-PYy/vrGFLHRpVveFa32UlM91jV9Hth/Ublwp84qMEZA=";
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
