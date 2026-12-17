{ mkTarget, config, ... }:
mkTarget {
  imports = [
    (import ./wallpaper.nix {
      inherit mkTarget;
      autoEnable =
        with config.services.xserver.windowManager;
        xmonad.enable || i3.enable;
      autoEnableExpr = ''
        with config.services.xserver.windowManager;
        xmonad.enable || i3.enable
      '';
      setCommand = command: {
        services.xserver.displayManager.sessionCommands = command;
      };
    })
  ];
}
