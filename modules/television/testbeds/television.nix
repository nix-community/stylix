{ lib, pkgs, ... }: {
  stylix.testbed.ui.command = {
    text = "tv files flake-parts";
    useTerminal = true;
  };

  home-manager.sharedModules = lib.singleton {
    programs = {
      bat.enable = true;
      television = {
        enable = true;
        extraPackages = with pkgs; [
          fd
          ripgrep
        ];
      };
    };

    dconf.settings."org/gnome/Console".theme = "auto";
  };
}
