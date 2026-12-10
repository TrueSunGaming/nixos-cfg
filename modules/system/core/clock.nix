{ ... }: {
  flake.nixosModules.clock = { lib, ... }: {
    time.hardwareClockInLocalTime = true;
    time.timeZone = "America/New_York";
    services.timesyncd.enable = lib.mkForce true;
  };
}
