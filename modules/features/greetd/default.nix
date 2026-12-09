{ lib, moduleWithSystem, ... }: {
  flake.nixosModules.greetd = moduleWithSystem (
    { self', ... }: {
      config = {
        services.greetd = {
          enable = true;
          settings =
            let
              hyprStartCmd = "${self'.packages.hyprland}/bin/start-hyprland";
            in
            rec {
              initial_session = {
                command = hyprStartCmd;
                user = "matthew";
              };
              default_session = initial_session;
            };
        };
      };
    }
  );
}
