{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-07";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "9deb0120de8b032c52be622e9be110623d1da24a";
    hash = "sha256-FlpQ+UVJf/VbpwrUFX9OdoN8I6OHpjuFx5sJvBC2b2c=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-dfzo6cuLgxmuBHU7r/EKHGo2OrXtwlLhzLZ4QXJvsxo=";
}
