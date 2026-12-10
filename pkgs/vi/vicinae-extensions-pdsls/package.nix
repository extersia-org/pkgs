{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-10";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "20a07d8b80af1878db705a53099ceca7a0928dad";
    hash = "sha256-5cXmkfpqcRzKBjoNCGwF1PIHIwZSIpcba+IcVfTq6Mk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-dfzo6cuLgxmuBHU7r/EKHGo2OrXtwlLhzLZ4QXJvsxo=";
}
