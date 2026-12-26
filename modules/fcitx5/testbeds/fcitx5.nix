{ lib, pkgs, ... }: {
  stylix.testbed.ui.command.text = ''
    ${lib.getExe pkgs.zenity} \
      --entry \
      --title="Fcitx 5" \
      --text="Click the field, press F4, then type 'st' to preview candidates."
  '';

  home-manager.sharedModules = lib.singleton {
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";

      # Quick Phrase avoids the need for a language-specific input method.
      fcitx5 = {
        settings.addons.quickphrase = {
          # Keep the candidate list limited to the predefined phrases.
          globalSection.Spell = false;
          sections.TriggerKey."0" = "F4";
        };
        quickPhrase = {
          st1 = "Stylix";
          st2 = "NixOS";
          st3 = "Home Manager";
        };
      };
    };
  };
}
