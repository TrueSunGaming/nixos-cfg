{ self, inputs, ... }: {
  flake.nixosConfigurations.test-vm = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      testVmConfiguration
      desktop
      apps
      vm
    ];
  };
}
