{ flake-parts-lib, ... }:
let
  settingsModule = { lib, ... }: {
    options.settings = {
      input = {
        mainMod = lib.mkOption {
          type = lib.types.str;
          default = "SUPER";
        };
      };
      style = {
        accentColor = lib.mkOption {
          type = lib.types.str;
          default = "#38bcb8";
        };
      };
    };
  };
in
{
  config.flake.nixosModules.settings = settingsModule;
  options.perSystem = flake-parts-lib.mkPerSystemOption settingsModule;
}
