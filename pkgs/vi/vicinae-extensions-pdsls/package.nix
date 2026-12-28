{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-28";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "61794a52a2b340206396f30a08282a2f453cd827";
    hash = "sha256-eLr/diRl5Umgnjadtcqbzw88mGyeuuXCyeKJRsNRNKk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-SRbrBhgBcA4sqbjIWHMBeSCxUeWmzjkkDB/NkWw2T28=";
}
