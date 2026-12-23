{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "pdsls";
  version = "0-unstable-2026-12-22";

  src = fetchFromGitHub {
    owner = "raycast";
    repo = "extensions";
    rev = "6b8f4797a241fc776c8eff7058aadf28702f25c1";
    hash = "sha256-eLr/diRl5Umgnjadtcqbzw88mGyeuuXCyeKJRsNRNKk=";
    sparseCheckout = [ "/extensions/pdsls" ];
  };

  npmDepsHash = "sha256-SRbrBhgBcA4sqbjIWHMBeSCxUeWmzjkkDB/NkWw2T28=";
}
