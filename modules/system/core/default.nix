{ self, ... }: {
  flake.nixosModules.core = { ... }: {
    imports = with self.nixosModules; [
      bootloader
      overlays
      user
    ];
  };
}
