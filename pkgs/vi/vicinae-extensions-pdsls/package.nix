{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-11";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "49dc935c5bbdbf41ee981b5fafdf6edcfb763715";
    hash = "sha256-5cXmkfpqcRzKBjoNCGwF1PIHIwZSIpcba+IcVfTq6Mk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-dfzo6cuLgxmuBHU7r/EKHGo2OrXtwlLhzLZ4QXJvsxo=";
}
