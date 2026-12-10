{
  lib,
  flake-parts-lib,
  moduleWithSystem,
  ...
}:
{
  config.flake.nixosModules.apps = moduleWithSystem (
    { pkgs, self', ... }: {
      config = {
        environment.systemPackages =
          with pkgs;
          with self'.packages;
          [
            helium
            hyprland
            kiri-shell
            kitty
            awww
            opencode
          ];
      };
    }
  );
  options.perSystem = flake-parts-lib.mkPerSystemOption (
    { lib, ... }: {
      options.usedApps = lib.mkOption {
        type = lib.types.lazyAttrsOf lib.types.str;
        default = { };
      };
    }
  );
  config.perSystem =
    {
      pkgs,
      lib,
      self',
      ...
    }:
    {
      usedApps =
        with pkgs;
        with self'.packages;
        {
          browser = lib.getExe helium;
          hyprctl = lib.getExe' pkgs.hyprland "hyprctl";
          launcher = lib.getExe' kiri-shell "kiri-launcher";
          sleep = lib.getExe' coreutils "sleep";
          terminal = lib.getExe kitty;
          wallpaper = "${awww}/bin/awww-daemon";
        };
    };
}
