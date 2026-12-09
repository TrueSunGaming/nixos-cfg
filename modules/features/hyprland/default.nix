{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.hyprland = moduleWithSystem (
    { self', ... }: {
      config = {
        hardware.graphics.enable = true;
        programs.hyprland = {
          package = self'.packages.hyprland;
        };
      };
    }
  );
  perSystem =
    {
      pkgs,
      lib,
      system,
      self',
      config,
      ...
    }:
    let
      configDir = ./config;

      nixData =
        with pkgs;
        with self'.packages;
        rec {
          inherit (config.usedApps)
            browser
            hyprctl
            launcher
            sleep
            terminal
            wallpaper
            ;

          autostart = [
            "${wallpaper}"
            "${lib.getExe kiri-shell}"
            "${lib.getExe waypaper} --restore"
            "${sleep} 1 && ${hyprctl} reload"
          ];
        };

      nixInfoDir = pkgs.writeTextDir "nix-info.lua" ''
        return ${lib.generators.toLua { } nixData}
      '';
    in
    {
      packages.hyprland = inputs.wrapper-modules.wrappers.hyprland.wrap {
        inherit pkgs;

        "hyprland.lua".path = "${configDir}/hyprland.lua";
        env.LUA_PATH = "${configDir}/?.lua;${nixInfoDir}/?.lua;;";
      };
    };
}
