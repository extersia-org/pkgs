{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-24";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "5a2f945e0a90333efadb897ece2d6c71bebdec82";
    hash = "sha256-eLr/diRl5Umgnjadtcqbzw88mGyeuuXCyeKJRsNRNKk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-SRbrBhgBcA4sqbjIWHMBeSCxUeWmzjkkDB/NkWw2T28=";
}
