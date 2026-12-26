{ mkTarget, ... }:
mkTarget {
  config = { colors }: {
    xdg.configFile."luciole/colors.toml".source = colors {
      template = ./colors.toml.mustache;
      extension = ".toml";
    };
  };
}
