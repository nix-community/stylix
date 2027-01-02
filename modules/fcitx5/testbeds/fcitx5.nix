{ lib, pkgs, ... }: {
  stylix.testbed.ui.command.text = ''
    ${lib.getExe pkgs.zenity} \
      --entry \
      --title="Fcitx 5" \
      --text="Click the field and type '/smile' to preview candidates."
  '';

  home-manager.sharedModules = lib.singleton {
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5.settings.addons.quickphrase.sections.TriggerKey."0" = "slash";
    };
  };
}
