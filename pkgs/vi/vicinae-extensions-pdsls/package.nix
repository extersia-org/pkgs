{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-14";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "2eed2d0fe19a892ad3995f37f1b0adf9da273a91";
    hash = "sha256-5cXmkfpqcRzKBjoNCGwF1PIHIwZSIpcba+IcVfTq6Mk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-dfzo6cuLgxmuBHU7r/EKHGo2OrXtwlLhzLZ4QXJvsxo=";
}
