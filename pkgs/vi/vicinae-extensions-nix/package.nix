{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "nix";
  version = "0-unstable-2026-11-04";

  src = fetchFromGitHub {
    owner = "vicinaehq";
    repo = "extensions";
    rev = "181904331f5289b53ee3443f98cfa5441d399f35";
    hash = "sha256-UR269g8GwB5jywGcxqViVscjl8gtvRO9XjtCoGnUbSs=";
  };

  npmDepsHash = "sha256-TEyCCDjAtRYX2uH2TpLfe4/hTzyfMiyDhzVdyQXhEus=";
}
