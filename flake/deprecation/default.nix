{
  imports = [ ./per-system-option.nix ];

  perSystem.stylix.aliases = [
    {
      output = "apps";
      old = "docs";
      new = "doc";
      until = 2511;
    }
    {
      output = "packages";
      old = "docs";
      new = "doc";
      until = 2511;
    }
  ];
}
