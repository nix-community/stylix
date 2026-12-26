{ lib, ... }: {
  name = "Sublime Text";
  homepage = "https://www.sublimetext.com/";
  maintainers = [ lib.maintainers.divyam234 ];
  description = ''
    Generates `Stylix.sublime-color-scheme` and `Stylix.sublime-theme` via
    `tinted-sublime-text`. Select them in `Preferences.sublime-settings`:

    ```json
    {
      "theme": "Stylix.sublime-theme",
      "color_scheme": "Packages/User/Stylix.sublime-color-scheme",
      "show_tab_close_buttons": true
    }
    ```
  '';
}
