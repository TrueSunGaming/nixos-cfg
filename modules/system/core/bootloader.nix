{ ... }: {
  flake.nixosModules.bootloader = { pkgs, ... }: {
    boot = {
      loader = {
        timeout = 2;
        efi.canTouchEfiVariables = true;
        limine.enable = true;
      };
      kernelPackages = pkgs.linuxPackages_latest;
    };
  };
}
