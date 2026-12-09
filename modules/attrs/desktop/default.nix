{ self, moduleWithSystem, ... }: {
  flake.nixosModules.desktop = moduleWithSystem (
    { ... }: {
      imports = with self.nixosModules; [
        core
        greetd
        hypr
      ];
    }
  );
}
