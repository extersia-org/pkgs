{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-09";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "a35d16d7452ec42feaa1a1b7a62ba0fbceaf8ed6";
    hash = "sha256-5cXmkfpqcRzKBjoNCGwF1PIHIwZSIpcba+IcVfTq6Mk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-dfzo6cuLgxmuBHU7r/EKHGo2OrXtwlLhzLZ4QXJvsxo=";
}
