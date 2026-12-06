{
  lib,
  buildNpmPackage,
  nix-update-script,
}:
# Adapted from https://github.com/isabelroses/dotfiles/blob/main/home/isabel/vicinae/extension.nix
lib.extendMkDerivation {
  constructDrv = buildNpmPackage;
  excludeDrvArgNames = [ "extName" ];

  extendDrvArgs =
    finalAttrs:
    { extName, ... }:
    {
      pname = "vicinae-extensions-${extName}";
      sourceRoot = "${finalAttrs.src.name}/extensions/${extName}";

      dontNpmInstall = true;
      npmBuildFlags = [
        "--"
        "-o"
        (placeholder "out")
      ];

      passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

      meta = {
        description = "${extName} extension for vicinae";
        inherit (finalAttrs.src.meta) homepage;
        maintainers = with lib.maintainers; [ isabelroses ];
      };
    };
}
