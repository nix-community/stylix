{
  mkTarget,
  lib,
  options,
  pkgs,
  ...
}:
mkTarget {
  imports = [
    (lib.mkRenamedOptionModuleWith {
      from = [
        "stylix"
        "targets"
        "dank-calendar"
      ];
      sinceRelease = 2705;
      to = [
        "stylix"
        "targets"
        "dux-calendar"
      ];
    })
  ];

  config = lib.optionals (options.programs ? dank-calendar) [
    ({ colors }: {
      programs.dank-calendar.settings = {
        colorSource = "custom";
        customThemeFile =
          let
            theme = with colors.withHashtag; {
              name = "Stylix";
              primary = base0D;
              primaryText = base00;
              primaryContainer = base0C;
              secondary = base0E;
              surface = base01;
              surfaceText = base05;
              surfaceVariant = base02;
              surfaceVariantText = base04;
              surfaceTint = base0D;
              background = base00;
              backgroundText = base05;
              outline = base03;
              surfaceContainer = base01;
              surfaceContainerHigh = base02;
              surfaceContainerHighest = base03;
              error = base08;
              warning = base0A;
              info = base0C;
            };
          in
          pkgs.writeText "dux-calendar-stylix-color-theme.json" (
            builtins.toJSON {
              dark = theme;
              light = theme;
            }
          );
      };
    })
  ];
}
