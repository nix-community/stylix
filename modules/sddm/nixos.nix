{
  mkTarget,
  config,
  lib,
  pkgs,
  ...
}:
let
  sddm = config.services.displayManager.sddm;

  # Settings under [Theme] in sddm.conf apply to every theme. Theme-specific
  # styling is gated on the active theme below; support for further themes
  # can be added alongside the Breeze blocks.
  isBreeze = sddm.enable && sddm.theme == "breeze";
in
mkTarget {
  config = [
    ({ cursor }: {
      environment.systemPackages = lib.mkIf sddm.enable [ cursor.package ];
      services.displayManager.sddm.settings.Theme = {
        CursorTheme = lib.mkDefault cursor.name;
        CursorSize = lib.mkDefault cursor.size;
      };
    })
    ({ fonts }: {
      services.displayManager.sddm.settings.Theme.Font =
        lib.mkDefault "${fonts.sansSerif.name},${toString fonts.sizes.desktop},-1,5,50,0,0,0,0,0";
    })

    # Breeze reads its colors from the KDE color scheme in the greeter
    # user's kdeglobals, which is where Plasma's SDDM settings module
    # copies them when syncing the login screen with the desktop.
    ({ colors }: {
      systemd.tmpfiles.settings."10-stylix-sddm" = lib.mkIf isBreeze {
        "${config.users.users.sddm.home}/.config".d = {
          user = "sddm";
          group = "sddm";
          mode = "0755";
        };
        "${config.users.users.sddm.home}/.config/kdeglobals"."L+".argument = toString (
          pkgs.writeText "stylix-sddm-kdeglobals" (
            let
              kdeLib = import ../kde/lib.nix { inherit lib colors; };
            in
            kdeLib.formatConfig kdeLib.colorscheme
          )
        );
      };
    })
    ({ image }: {
      # theme.conf.user overrides theme.conf from the same directory.
      environment.systemPackages = lib.mkIf isBreeze [
        (pkgs.writeTextDir "share/sddm/themes/breeze/theme.conf.user" ''
          [General]
          type=image
          background=${image}
        '')
      ];
    })
  ];
}
