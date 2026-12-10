{ makeVicinaeExtension, fetchFromGitHub }:
makeVicinaeExtension {
  extName = "bluetooth";
  version = "0-unstable-2026-12-09";

  src = fetchFromGitHub {
    owner = "vicinaehq";
    repo = "extensions";
    rev = "c27cc657ec6a16f24c8b202bfbd3d9c600fdf632";
    hash = "sha256-//dogaU02IhMXFgFOcyUfucN7O1zWzxvYGZbwUK7HjI=";
  };

  npmDepsHash = "sha256-F/vURwdEPwzZwlS4j0lGV8aN7VDGmdiV+WCy2vXN2Eo=";

  # usocket 0.3.0 requires `debug` without declaring it as a dependency,
  # so esbuild cannot resolve it; stub out the logger.
  preBuild = ''
    substituteInPlace node_modules/usocket/index.js \
      --replace-fail "var debug = require('debug')(\"usocket\");" "var debug = function () { };"
  '';
}
