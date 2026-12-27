{ lib, pkgs, ... }:
let
  package = pkgs.presenterm;
in
{
  stylix.testbed.ui.application = {
    name = "presenterm";
    inherit package;
  };

  home-manager.sharedModules = lib.singleton {
    programs.presenterm = {
      enable = true;
      inherit package;
    };
  };
}
