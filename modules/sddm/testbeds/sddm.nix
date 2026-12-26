{ lib, ... }: {
  # Plasma provides the Breeze SDDM theme.
  stylix.testbed.ui.graphicalEnvironment = "kde";

  services.displayManager = {
    # Stay on the login screen so the theme is visible.
    autoLogin.enable = lib.mkForce false;
    sddm.theme = "breeze";
  };
}
