{ mkTarget, lib, ... }:
mkTarget {
  config =
    { colors }:
    let
      rgba =
        color: alpha:
        lib.concatStringsSep " " [
          colors."${color}-dec-r"
          colors."${color}-dec-g"
          colors."${color}-dec-b"
          alpha
        ];
    in
    {
      programs.sioyek.config = with colors.withHashtag; {
        startup_commands = [ "toggle_custom_color" ];
        background_color = base00;
        dark_mode_background_color = base00;
        custom_color_mode_empty_background_color = base00;
        text_highlight_color = base0A;
        search_highlight_color = base0A;
        link_highlight_color = base0D;
        synctex_highlight_color = base0B;
        highlight_color_a = base0A;
        highlight_color_b = base0B;
        highlight_color_c = base0D;
        highlight_color_d = base08;
        highlight_color_e = base0E;
        highlight_color_f = base09;
        highlight_color_g = base0A;
        custom_background_color = base00;
        custom_text_color = base05;
        ui_text_color = base05;
        ui_background_color = base01;
        ui_selected_text_color = base05;
        ui_selected_background_color = base02;
        status_bar_color = base01;
        status_bar_text_color = base05;
        freetext_bookmark_color = base08;
        unselected_search_highlight_color = base0E;
        ruler_color = base0A;
        ruler_marker_color = base02;
        page_separator_color = base01;

        visual_mark_color = rgba "base04" "0.1";
        keyboard_select_background_color = rgba "base02" "1";
        keyboard_select_text_color = rgba "base05" "1";
        keyboard_selected_tag_text_color = rgba "base05" "1";
        keyboard_selected_tag_background_color = rgba "base05" "1";
      };
    };
}
