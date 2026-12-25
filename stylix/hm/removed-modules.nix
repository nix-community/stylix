{ lib, ... }: {
  imports = [
    # wayprompt: removed 2026-11-22
    (lib.mkRemovedOptionModule [ "stylix" "targets" "wayprompt" ]
      "wayprompt has been removed from nixpkgs and home-manager due to failure to build and lack of upstream maintenance"
    )
    # cavalier: removed 2026-12-09
    (lib.mkRemovedOptionModule [ "stylix" "targets" "cavalier" ]
      "the cavalier target has been removed as it has been dropped from nixpkgs due to lack of maintenance upstream"
    )
  ];
}
