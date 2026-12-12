{ ... }: {
  flake.nixosModules.vm = { ... }: {
    virtualisation = rec {
      vmVariant = {
        virtualisation = {
          cores = 8;
          memorySize = 16384;
        };
      };
      vmVariantWithBootLoader = vmVariant;
    };
    services.qemuGuest.enable = true;
    settings.input.mainMod = "ALT";
  };
}
