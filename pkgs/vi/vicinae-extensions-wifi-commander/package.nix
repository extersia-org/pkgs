{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "wifi-commander";
  version = "0-unstable-2026-11-04";

  src = fetchFromGitHub {
    owner = "vicinaehq";
    repo = "extensions";
    rev = "181904331f5289b53ee3443f98cfa5441d399f35";
    hash = "sha256-UR269g8GwB5jywGcxqViVscjl8gtvRO9XjtCoGnUbSs=";
  };

  npmDepsHash = "sha256-jwqICwIlJPRV3UdFBtA5ltjR8dImPFtsOqda1MqPMY4=";
}
