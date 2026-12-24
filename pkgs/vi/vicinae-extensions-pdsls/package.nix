{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-23";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "8fe58f6624e9fc39685d9729c4bc768818efb592";
    hash = "sha256-eLr/diRl5Umgnjadtcqbzw88mGyeuuXCyeKJRsNRNKk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-SRbrBhgBcA4sqbjIWHMBeSCxUeWmzjkkDB/NkWw2T28=";
}
