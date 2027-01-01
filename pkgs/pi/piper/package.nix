{
  lib,
  tailwindcss_4,
  buildGoLatestModule,
  fetchFromGitHub,
  nix-update-script,
}:
buildGoLatestModule {
  pname = "piper";
  version = "0.5.0-unstable-2026-12-31";

  src = fetchFromGitHub {
    owner = "teal-fm";
    repo = "piper";
    rev = "a37202e18a1654726f9026904edac488e87f10f6";
    hash = "sha256-mifFlUapKuUt+0lkXPJ2oekevJC/xHDzxMBRpkk3zm0=";
  };

  postPatch = ''
    if ! patch --force --reverse --silent --dry-run -p1 < ${./share-oauth-session.patch} >/dev/null 2>&1; then
      patch --force --forward -p1 < ${./share-oauth-session.patch}
    fi
  '';

  vendorHash = "sha256-8k4Dh6CDbNztjW8WCzwJ/IAePFN9zGNyNcOJRUXuzls=";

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
