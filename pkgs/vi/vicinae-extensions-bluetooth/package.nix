{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "bluetooth";
  version = "0-unstable-2026-11-04";

  src = fetchFromGitHub {
    owner = "vicinaehq";
    repo = "extensions";
    rev = "181904331f5289b53ee3443f98cfa5441d399f35";
    hash = "sha256-UR269g8GwB5jywGcxqViVscjl8gtvRO9XjtCoGnUbSs=";
  };

  npmDepsHash = "sha256-F/vURwdEPwzZwlS4j0lGV8aN7VDGmdiV+WCy2vXN2Eo=";

  # usocket 0.3.0 requires `debug` without declaring it as a dependency,
  # so esbuild cannot resolve it; stub out the logger.
  preBuild = ''
    substituteInPlace node_modules/usocket/index.js \
      --replace-fail "var debug = require('debug')(\"usocket\");" "var debug = function () { };"
  '';
}
