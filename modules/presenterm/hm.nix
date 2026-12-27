{ mkTarget, lib, ... }:
mkTarget {
  config =
    { colors, polarity }:
    {
      programs.presenterm = {
        themes.stylix = {
          extends = polarity;

          default = {
            margin.percent = 8;
            colors = {
              foreground = colors.base05;
              background = colors.base00;
            };
          };

          slide_title = {
            prefix = "█";
            alignment = "left";
            padding_bottom = 1;
            colors.foreground = colors.base08;
            bold = true;
            font_size = 1;
          };

          code = {
            alignment = "center";
            minimum_size = 50;
            minimum_margin.percent = 8;
            theme_name = "base16-stylix";
            padding = {
              horizontal = 2;
              vertical = 1;
            };
            background = false;
          };

          execution_output = {
            colors = {
              foreground = colors.base05;
              background = colors.base01;
            };
            status = {
              running.foreground = colors.base0C;
              success.foreground = colors.base0B;
              failure.foreground = colors.base08;
              not_started.foreground = colors.base09;
            };
          };

          inline_code.colors = {
            foreground = colors.base0B;
            background = colors.base02;
          };

          intro_slide = {
            title = {
              alignment = "center";
              colors.foreground = colors.base0D;
              font_size = 2;
            };
            subtitle = {
              alignment = "center";
              colors.foreground = colors.base0C;
            };
            author = {
              alignment = "center";
              colors.foreground = colors.base06;
              positioning = "page_bottom";
            };
          };

          headings = {
            h1 = {
              prefix = "██";
              colors.foreground = colors.base09;
            };
            h2 = {
              prefix = "▓▓▓";
              colors.foreground = colors.base0B;
            };
            h3 = {
              prefix = "▒▒▒▒";
              colors.foreground = colors.base0C;
            };
            h4 = {
              prefix = "░░░░░";
              colors.foreground = colors.base0D;
            };
            h5 = {
              prefix = "░░░░░░";
              colors.foreground = colors.base0E;
            };
            h6 = {
              prefix = "░░░░░░░";
              colors.foreground = colors.base0F;
            };
          };

          block_quote = {
            prefix = "▍ ";
            colors = {
              foreground = colors.base06;
              background = colors.base01;
            };
          };

          alert = {
            prefix = "▍ ";
            base_colors = {
              foreground = colors.base06;
              background = colors.base01;
            };
            styles = {
              note.color = colors.base0D;
              tip.color = colors.base0B;
              important.color = colors.base0E;
              warning.color = colors.base09;
              caution.color = colors.base08;
            };
          };

          typst.colors = {
            foreground = colors.base06;
            background = colors.base01;
          };

          footer = {
            style = "template";
            left = "{author}";
            center = "{event}";
            right = "{current_slide} / {total_slides}";
            colors.foreground = colors.base04;
          };

          modals.selection_colors.foreground = colors.base09;

          mermaid = {
            background = "transparent";
            theme = polarity;
          };

          d2.theme = if polarity == "dark" then 200 else 100;

          layout_grid.color = colors.base0D;
        };

        settings.defaults.theme = lib.mkDefault "stylix";
      };

      # The code highlighting theme reuses the bat template, the same way
      # the yazi target does.
      xdg.configFile."presenterm/themes/highlighting/base16-stylix.tmTheme".source = colors {
        template = ../bat/base16-stylix.tmTheme.mustache;
        extension = ".tmTheme";
      };
    };
}
