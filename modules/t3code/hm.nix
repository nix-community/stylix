{
  config,
  lib,
  mkTarget,
  options,
  ...
}:
mkTarget {
  config = lib.optionals (options ? programs.t3code.themes) [
    (
      { colors, polarity }:
      let
        c = colors.withHashtag;
        mutedText = "${c.base05}cc";
      in
      {
        programs.t3code = lib.mkIf config.programs.t3code.enable {
          userSettings.defaultTheme = lib.mkDefault "stylix";
          themes.stylix = {
            version = 1;
            name = "Stylix";
            appearance = if polarity == "either" then "light" else polarity;
            colors = {
              canvas = c.base00;
              chrome = c.base00;
              toolbar = c.base00;
              toolbarForeground = c.base05;
              toolbarBorder = c.base02;
              toolbarControl = c.base01;
              toolbarControlForeground = c.base05;
              toolbarControlHover = c.base02;
              surface = c.base01;
              surfaceRaised = c.base02;
              surfaceOverlay = c.base02;
              text = c.base05;
              textMuted = mutedText;
              border = c.base02;
              input = c.base02;
              focus = c.base0D;
              accent = c.base0D;
              accentForeground = c.base00;
              secondary = c.base02;
              secondaryForeground = c.base05;
              muted = c.base01;
              mutedForeground = mutedText;
              placeholder = mutedText;
              secondaryLabel = mutedText;
              iconMuted = mutedText;
              error = c.base08;
              errorForeground = c.base08;
              errorSurface = "${c.base08}1a";
              warning = c.base0A;
              warningForeground = c.base0A;
              warningSurface = "${c.base0A}1a";
              update = c.base0D;
              updateForeground = c.base0D;
              updateSurface = "${c.base0D}1a";
              accentSurface = c.base02;
              accentSurfaceForeground = c.base05;
              messageSurface = c.base02;
              messageForeground = c.base05;
              messageAction = c.base0D;
              messageActionForeground = c.base00;
              messageActionHover = c.base0E;
              codeBackground = c.base01;
              codeForeground = c.base05;
              searchMatchBackground = c.base0A;
              searchMatchForeground = c.base00;
              searchMatchActiveBackground = c.base09;
              searchMatchActiveForeground = c.base00;
              sidebar = c.base01;
              sidebarForeground = c.base05;
              sidebarMutedForeground = mutedText;
              sidebarControlSurface = c.base02;
              sidebarRowHover = c.base02;
              sidebarRowActive = c.base03;
              sidebarRowSelected = c.base02;
              sidebarBorder = c.base02;
              terminalBackground = c.base00;
              terminalForeground = c.base05;
              terminalCursor = c.base0D;
              terminalSelection = "${c.base0D}4d";
              terminalScrollbar = c.base02;
              terminalScrollbarHover = c.base03;
            };
          };
        };
      }
    )
  ];
}
