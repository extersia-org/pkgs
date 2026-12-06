{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-11-14";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "87abd696c19759d2e56553940235d7a653d0b8a6";
    hash = "sha256-y6wFE5XUmSG2NMDKIW+GVcgXnVor4K10vCSjMH+WCZE=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-dfzo6cuLgxmuBHU7r/EKHGo2OrXtwlLhzLZ4QXJvsxo=";
}
