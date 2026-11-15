{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.fish = moduleWithSystem (
    { pkgs, self', ... }: {
      config = {
        programs.fish = {
          enable = true;
        };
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
