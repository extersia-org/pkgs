{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "wifi-commander";
  version = "0-unstable-2026-11-20";

  src = fetchFromGitHub {
    owner = "vicinaehq";
    repo = "extensions";
    rev = "85282aa0fee6a3b8563db89f1874833c9e33e231";
    hash = "sha256-XMuPu1ycx4aXiBuxwabMSAMYGhimZaEvfkPSf0GgneY=";
  };

  npmDepsHash = "sha256-jwqICwIlJPRV3UdFBtA5ltjR8dImPFtsOqda1MqPMY4=";
}
