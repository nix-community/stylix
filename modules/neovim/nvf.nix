mkTarget:
{ lib, options, ... }:
mkTarget {
  name = "nvf";
  humanName = "nvf";

  options = {
    plugin = lib.mkOption {
      type = lib.types.enum [
        "base16"
        "mini-base16"
      ];
      default = "base16";
      description = "Plugin used for the colorscheme";
    };
    transparentBackground = lib.mkEnableOption "background transparency for the main Neovim window";
  };

  config = lib.optionals (options.programs ? nvf) [
    ({ colors, cfg }: {
      programs.nvf.settings.vim = {
        theme = {
          enable = true;
          default = cfg.plugin;
          themes.${cfg.plugin} =
            let
              base16-colors = {
                inherit (colors.withHashtag)
                  base00
                  base01
                  base02
                  base03
                  base04
                  base05
                  base06
                  base07
                  base08
                  base09
                  base0A
                  base0B
                  base0C
                  base0D
                  base0E
                  base0F
                  ;
              };
            in
            {
              enable = true;
              setupOpts = base16-colors;
            };
        };
        statusline = lib.mkIf (cfg.plugin == "base16") {
          lualine.setupOpts.options.theme = "base16";
        };
      };
    })
    ({ cfg, inputs }: {
      programs.nvf.settings.vim.luaConfigRC.transparent =
        lib.mkIf cfg.transparentBackground
          (
            inputs.nvf.lib.nvim.dag.entryAfter [ "theme" ] ''
              local groups = {
                "Normal",
                "NormalNC",
                "NormalFloat",
                "FloatBorder",
                "SignColumn",
                "EndOfBuffer",
                "MsgArea",
                "StatusLine",
                "StatusLineNC",
                "TabLineFill",
              }

              for _, group in ipairs(groups) do
                vim.api.nvim_set_hl(0, group, { bg = "none", ctermbg = "none" })
              end
            ''
          );
    })
  ];
}
