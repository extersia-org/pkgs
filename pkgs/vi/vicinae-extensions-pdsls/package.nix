{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-17";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "f50b00984598cb6a784910f6245cabc5e1ef020a";
    hash = "sha256-eLr/diRl5Umgnjadtcqbzw88mGyeuuXCyeKJRsNRNKk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-SRbrBhgBcA4sqbjIWHMBeSCxUeWmzjkkDB/NkWw2T28=";
}
