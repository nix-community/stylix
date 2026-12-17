{ inputs, ... }: {
  perSystem =
    {
      lib,
      pkgs,
      system,
      ...
    }:
    let
      # Opting into the old feh target must work without enabling Xresources.
      wallpaperOnly = {
        stylix = {
          enable = true;
          autoEnable = false;
          image = ../../gnome.png;
          targets.feh = {
            enable = true;
            imageScalingMode.override = "center";
          };
        };
      };

      hm = inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = [
          inputs.self.homeModules.stylix
          wallpaperOnly
          {
            home = {
              username = "test";
              homeDirectory = "/home/test";
              stateVersion = "26.05";
            };
          }
        ];
      };

      os = inputs.nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          inputs.self.nixosModules.stylix
          wallpaperOnly
          { system.stateVersion = "26.05"; }
        ];
      };

      hasWallpaper = lib.hasInfix "--no-fehbg --bg-center ";
      check =
        assert !hm.config.stylix.targets.x11.enable;
        assert hasWallpaper hm.config.xsession.initExtra;
        assert hasWallpaper os.config.services.xserver.displayManager.sessionCommands;
        pkgs.runCommand "x11-wallpaper" { } "mkdir $out";
    in
    lib.mkIf (system == "x86_64-linux") {
      checks.x11-wallpaper = check;
      ci.nixbot.x11-wallpaper = check;
    };
}
