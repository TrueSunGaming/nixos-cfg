{ self, ... }: {
  flake.nixosModules.hypr = { ... }: {
    imports = with self.nixosModules; [
      hyprland
    ];

    config = {
      programs.hyprland = {
        enable = true;
      };
    };
  };
}
