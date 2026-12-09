{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.fish = moduleWithSystem (
    { pkgs, self', ... }: {
      config = {
        programs.fish = {
          enable = true;
          package = self'.packages.fish;
        };
        users.defaultUserShell = self'.packages.fish;
      };
    }
  );
  perSystem =
    {
      pkgs,
      inputs',
      lib,
      ...
    }:
    {
      packages.fish = inputs.wrapper-modules.wrappers.fish.wrap {
        inherit pkgs;
      };
    };
}
