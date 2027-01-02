{ lib, ... }: {
  stylix.testbed.ui.command.text = "strata";

  home-manager.sharedModules = lib.singleton {
    xdg.configFile."strata/settings.toml".text = ''
      mode = "theme"
      theme = "stylix-0"
    '';
  };
}
