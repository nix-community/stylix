{ lib, ... }: {
  name = "Heroic Games Launcher";
  homepage = "https://heroicgameslauncher.com";
  maintainers = [ lib.maintainers.j0nnyIO ];
  description = ''
    Applies Stylix colors and fonts to Heroic Games Launcher via custom theme.
    
    The theme will be installed to ~/.config/heroic/themes/stylix.css.
    To use it, set the Custom Themes Path in Heroic's Accessibility settings
    to ~/.config/heroic/themes/ and select "stylix" from the theme dropdown.
  '';
}