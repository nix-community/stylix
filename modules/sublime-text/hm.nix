{
  lib,
  mkTarget,
  pkgs,
  ...
}:
mkTarget {
  autoEnable = false;

  config =
    { colors, inputs }:
    let
      colorScheme = colors {
        templateRepo = inputs.tinted-sublime-text;
        target = "base16-color-scheme";
        extension = ".sublime-color-scheme";
      };

      sublimeTheme = colors {
        templateRepo = inputs.tinted-sublime-text;
        target = "base16-sublime-theme";
        extension = ".sublime-theme";
      };

      packageFiles = prefix: {
        "${prefix}/tinted_theming".source = inputs.tinted-sublime-text;
        "${prefix}/User/Stylix.sublime-color-scheme".source = colorScheme;
        "${prefix}/User/Stylix.sublime-theme".source = sublimeTheme;
      };
    in
    lib.mkMerge [
      (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        home.file = packageFiles "Library/Application Support/Sublime Text/Packages";
      })
      (lib.mkIf (!pkgs.stdenv.hostPlatform.isDarwin) {
        xdg.configFile = packageFiles "sublime-text/Packages";
      })
    ];
}
