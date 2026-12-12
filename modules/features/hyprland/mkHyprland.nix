{ lib, inputs, ... }: {
  perSystem =
    {
      pkgs,
      lib,
      self',
      config,
      ...
    }:
    let
      configDir = ./config;

      mkHyprland =
        settings:
        let
          usedApps = config.usedApps;
          nixData = {
            autostart = [
              "${usedApps.wallpaper}"
              "${lib.getExe self'.packages.kiri-shell}"
              "${lib.getExe pkgs.waypaper} --restore"
              "${usedApps.sleep} 1 && ${usedApps.hyprctl} reload"
              "${usedApps.terminal}"
            ];
          };
          nixInfoDir = pkgs.writeTextDir "nix-info.lua" ''
            return ${lib.generators.toLua { } (usedApps // nixData)}
          '';
          nixSettingsDir = pkgs.writeTextDir "nix-settings.lua" ''
            return ${lib.generators.toLua { } settings}
          '';
        in
        inputs.wrapper-modules.wrappers.hyprland.wrap {
          inherit pkgs;
          "hyprland.lua".path = "${configDir}/hyprland.lua";
          env.LUA_PATH = "${configDir}/?.lua;${nixInfoDir}/?.lua;${nixSettingsDir}/?.lua;;";
        };
    in
    {
      legacyPackages.mkHyprland = mkHyprland;
    };
}
