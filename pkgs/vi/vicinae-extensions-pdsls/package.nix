{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-17";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "588f6fe248482f5be8b6016f8da7526176aa00c8";
    hash = "sha256-0rFQT/PEwOnOEuQOJFIXvM/wzbtfcspr6Lzb9SMvLRg=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-rSOSwLKM1Lcu5foAGPV7rHLmWIXyGm8IGqsRS4zAnR0=";
}
