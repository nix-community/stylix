{ lib, ... }: {
  stylix.testbed = {
    # TODO: disabled due to quickshell build failure
    # See: https://github.com/nix-community/stylix/issues/2595
    enable = false;

    ui = {
      graphicalEnvironment = "hyprland";
      command.text = "noctalia-shell --no-duplicate";
    };
  };

  home-manager.sharedModules = lib.singleton {
    programs.noctalia-shell.enable = true;
  };
}
