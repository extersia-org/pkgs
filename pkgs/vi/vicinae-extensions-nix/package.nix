{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "nix";
  version = "0-unstable-2026-12-09";

  src = fetchFromGitHub {
    owner = "vicinaehq";
    repo = "extensions";
    rev = "c27cc657ec6a16f24c8b202bfbd3d9c600fdf632";
    hash = "sha256-//dogaU02IhMXFgFOcyUfucN7O1zWzxvYGZbwUK7HjI=";
  };

  npmDepsHash = "sha256-TEyCCDjAtRYX2uH2TpLfe4/hTzyfMiyDhzVdyQXhEus=";
}
