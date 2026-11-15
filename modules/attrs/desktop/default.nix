{ moduleWithSystem, self, ... }: {
  flake.nixosModules.desktop = moduleWithSystem (
    { pkgs, ... }: {
      imports = with self.nixosModules; [
        core
        fish
      ];
    }
  );
}
