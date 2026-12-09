{ ... }: {
  flake.nixosModules.clock = { ... }: {
    time.hardwareClockInLocalTime = true;
  };
}
