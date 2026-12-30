{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  wrapGAppsHook4,
  glib,
  gtk4,
  nix-update-script,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "xdg-desktop-portal-gtk4";
  version = "1.7.2";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "JohnRTitor";
    repo = "xdg-desktop-portal-gtk4";
    tag = "v${finalAttrs.version}";
    hash = "sha256-8RtRBjtHSS8K+A7QZJkl5u0II4dpvsov1se5BAu1toE=";
  };

  cargoHash = "sha256-jEgAN2HwNW91gcMQ2/fEmOMWNkdcUO5/HnS5WvW6ePI=";

  nativeBuildInputs = [
    pkg-config
    wrapGAppsHook4
  ];

  buildInputs = [
    glib
    gtk4
  ];

  makeFlags = [
    "PREFIX=${placeholder "out"}"
    "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
  ];

  dontCargoInstall = true;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "GTK4 implementation of xdg-desktop-portal in Rust";
    homepage = "https://github.com/JohnRTitor/xdg-desktop-portal-gtk4";
    license = lib.licenses.lgpl21Only;
    maintainers = with lib.maintainers; [ isabelroses ];
    mainProgram = "xdg-desktop-portal-gtk4";
    # gdk4-wayland and gdk4-x11 require the GTK4 backends, which nixpkgs does
    # not build on Darwin.
    platforms = lib.platforms.linux;
  };
})
