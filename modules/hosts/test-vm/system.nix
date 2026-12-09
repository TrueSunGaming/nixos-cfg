{ inputs, ... }: {
  flake.nixosModules.testVmConfiguration = { pkgs, ... }: {
    nixpkgs.hostPlatform = "x86_64-linux";
    environment.systemPackages = with pkgs; [
      git
      btop
    ];
  };
}
