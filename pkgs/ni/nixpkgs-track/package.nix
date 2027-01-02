{
  lib,
  openssl,
  pkg-config,
  rustPlatform,
  nix-update-script,
  fetchFromGitHub,
}:
rustPlatform.buildRustPackage {
  pname = "nixpkgs-track";
  version = "0.6.0-unstable-2027-01-01";

  src = fetchFromGitHub {
    owner = "uncenter";
    repo = "nixpkgs-track";
    rev = "e4d6f95d42f5cb6b5b0a0ab2b1435dd71a6f3dc4";
    hash = "sha256-fdiIoHMcT0JF4oW/p+z7y3hfJyfIN293OrQZBIbqk6U=";
  };

  cargoHash = "sha256-zvK+/924I8iawpKRSiDhwyoYet/qXpL0Z1lUAYk41TQ=";

  buildInputs = [ openssl ];
  nativeBuildInputs = [ pkg-config ];

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version"
      "branch=HEAD"
    ];
  };

  meta = {
    description = "Track where Nixpkgs pull requests have reached";
    homepage = "https://github.com/uncenter/nixpkgs-track";
    license = lib.licenses.mit;
    mainProgram = "nixpkgs-track";
    maintainers = with lib.maintainers; [ isabelroses ];
  };
}
