{ lib, ... }: {
  name = "SDDM";
  homepage = "https://github.com/sddm/sddm";
  maintainers = [ lib.maintainers.marcolongol ];
  description = ''
    The cursor and font are applied to any SDDM theme. Colors and the
    wallpaper are currently only applied to the Breeze theme, which is
    selected with `services.displayManager.sddm.theme = "breeze";`.

    Breeze ships with Plasma and imports Plasma's QML modules. Without
    `services.desktopManager.plasma6.enable`, the theme files and those
    modules must be installed separately, otherwise SDDM shows QML import
    errors and falls back to its built-in theme.

    For Breeze, the color scheme is linked into the greeter user's
    `kdeglobals`, replacing whatever Plasma's "sync login screen" button
    wrote there.
  '';
}
