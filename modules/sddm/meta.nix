{ lib, ... }: {
  name = "SDDM";
  homepage = "https://github.com/sddm/sddm";
  maintainers = [ lib.maintainers.marcolongol ];
  description = ''
    The cursor and font are applied to any SDDM theme. Colors and the
    wallpaper are currently only applied to the Breeze theme, which is
    selected with `services.displayManager.sddm.theme = "breeze";`.
  '';
}
