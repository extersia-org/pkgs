{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-13";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "cd0a89be3f6177b2814a4cd1316e7c32c3b49742";
    hash = "sha256-5cXmkfpqcRzKBjoNCGwF1PIHIwZSIpcba+IcVfTq6Mk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-dfzo6cuLgxmuBHU7r/EKHGo2OrXtwlLhzLZ4QXJvsxo=";
}
