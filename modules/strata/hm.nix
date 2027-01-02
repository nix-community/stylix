{ mkTarget, ... }:
mkTarget {
  config = [
    ({ colors }: {
      xdg.configFile."strata/themes/stylix-0.toml".text = with colors.withHashtag; ''
        name = "stylix"
        background = "${base00}"
        surface = "${base01}"
        text = "${base05}"
        accent = "${base0D}"
        danger = "${base08}"
        muted = "${base02}"
        highlight = "${base02}"
        border = "${base03}"
        dim_text = "${base04}"
        syntax_keyword = "${base0E}"
        syntax_string = "${base0B}"
        syntax_constant = "${base09}"
        syntax_type = "${base0A}"
        syntax_preprocessor = "${base0C}"
      '';
    })
  ];
}
