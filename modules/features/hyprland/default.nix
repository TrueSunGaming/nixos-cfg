{
  inputs,
  self,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.hyprland = moduleWithSystem (
    { self', ... }:
    { config, ... }: {
      imports = [ self.nixosModules.settings ];

      config = {
        hardware.graphics.enable = true;
        programs.hyprland = {
          package = self'.legacyPackages.mkHyprland config.settings;
        };
      };
    }
  );
  perSystem = { self', config, ... }: {
    packages.hyprland = self'.legacyPackages.mkHyprland config.settings;
  };
}
