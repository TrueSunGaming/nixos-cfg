{ ... }: {
  flake.nixosModules.user = { ... }: {
    users.users.matthew = {
      isNormalUser = true;
      initialPassword = "123";
      extraGroups = [
        "root"
        "wheel"
      ];
    };
  };
}
