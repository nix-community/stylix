mkTarget:
{ lib, options, ... }:
mkTarget {
  name = "nixcord";
  humanName = "Nixcord";

  options = {
    themeBody = lib.mkOption {
      type = lib.types.lines;
      default = "";
      internal = true;
    };
    extraCss = lib.mkOption {
      description = "Extra CSS to added to Nixcord's theme";
      type = lib.types.lines;
      default = "";
    };
  };

  config = import ./common/theme-elements.nix "nixcord" ++ [
    (
      { cfg }:
      lib.mkIf
        (cfg.themeBody != import ./common/theme-header.nix || cfg.extraCss != "")
        (
          lib.optionalAttrs (options.programs ? nixcord) {
            programs.nixcord.config = {
              themes.stylix = cfg.themeBody + cfg.extraCss;
              enabledThemes = [ "stylix.css" ];
            };
          }
        )
    )
  ];
}
