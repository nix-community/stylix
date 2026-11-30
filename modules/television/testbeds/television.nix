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
        channels.files = {
          metadata = {
            name = "files";
            description = "A channel to select files and directories";
            requirements = [
              "fd"
              "bat"
            ];
          };
          source.command = [
            {
              name = "Default";
              run = "fd -t f";
            }
            {
              name = "Hidden";
              run = "fd -t f -H";
            }
          ];
          preview.command = "bat -n --color=always '{}'";
          keybindings = {
            shortcut = "f1";
            f12 = "actions:edit";
            "ctrl-up" = "actions:goto_parent_dir";
          };
          actions = {
            edit = {
              description = "Opens the selected entries with the default editor (falls back to vim)";
              command = "\${EDITOR:-vim} {}";
              shell = "bash";
              mode = "execute";
            };
            goto_parent_dir = {
              description = "Re-opens tv in the parent directory";
              command = "tv files ..";
              mode = "execute";
            };
          };
        };
      };
    };

    dconf.settings."org/gnome/Console".theme = "auto";
  };
}
