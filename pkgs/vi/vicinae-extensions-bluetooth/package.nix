{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "bluetooth";
  version = "0-unstable-2026-11-20";

  src = fetchFromGitHub {
    owner = "vicinaehq";
    repo = "extensions";
    rev = "85282aa0fee6a3b8563db89f1874833c9e33e231";
    hash = "sha256-XMuPu1ycx4aXiBuxwabMSAMYGhimZaEvfkPSf0GgneY=";
  };

  npmDepsHash = "sha256-F/vURwdEPwzZwlS4j0lGV8aN7VDGmdiV+WCy2vXN2Eo=";

  # usocket 0.3.0 requires `debug` without declaring it as a dependency,
  # so esbuild cannot resolve it; stub out the logger.
  preBuild = ''
    substituteInPlace node_modules/usocket/index.js \
      --replace-fail "var debug = require('debug')(\"usocket\");" "var debug = function () { };"
  '';
}
