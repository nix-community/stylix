{
  config,
  lib,
  mkTarget,
  ...
}:
mkTarget {
  imports = [
    (lib.mkRenamedOptionModule
      [ "stylix" "targets" "river" "enable" ]
      [ "stylix" "targets" "river-classic" "enable" ]
    )
  ];

  config = [
    ({ colors }: {
      wayland.windowManager.river-classic.settings =
        let
          inherit (config.lib.stylix) mkHexColor;
        in
        {
          border-color-focused = mkHexColor colors.base0D;
          border-color-unfocused = mkHexColor colors.base03;
          border-color-urgent = mkHexColor colors.base08;
          background-color = mkHexColor colors.base00;
        };
    })
    ({ cursor }: {
      wayland.windowManager.river-classic.settings.xcursor-theme =
        "${cursor.name} ${toString cursor.size}";
    })
  ];
}
