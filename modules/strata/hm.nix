{ mkTarget, ... }:
mkTarget {
  config = [
    ({ colors }: {
      xdg.configFile."strata/themes/stylix-0.toml".text = ''
        name = "stylix"
        background = "${colors.withHashtag.base00}"
        surface = "${colors.withHashtag.base01}"
        text = "${colors.withHashtag.base05}"
        accent = "${colors.withHashtag.base0D}"
        danger = "${colors.withHashtag.base08}"
        muted = "${colors.withHashtag.base02}"
        highlight = "${colors.withHashtag.base02}"
        border = "${colors.withHashtag.base03}"
        dim_text = "${colors.withHashtag.base04}"
        syntax_keyword = "${colors.withHashtag.base0E}"
        syntax_string = "${colors.withHashtag.base0B}"
        syntax_constant = "${colors.withHashtag.base09}"
        syntax_type = "${colors.withHashtag.base0A}"
        syntax_preprocessor = "${colors.withHashtag.base0C}"
      '';
    })
  ];
}
