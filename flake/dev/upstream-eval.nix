{ inputs, ... }: {
  perSystem =
    { pkgs, lib, ... }:
    let
      # Exercise the default targets without configuring any applications.
      system = lib.nixosSystem {
        inherit (pkgs.stdenv.hostPlatform) system;

        modules = [
          inputs.self.nixosModules.stylix
          inputs.home-manager.nixosModules.home-manager
          # The explicit color scheme avoids import-from-derivation.
          ../../stylix/testbed/themes/dark.nix
          ({ config, ... }: {
            users.users.guest.isNormalUser = true;
            nixpkgs.config.allowAliases = false;

            # Satisfy the NixOS boot and root filesystem assertions.
            fileSystems."/" = {
              device = "/dev/disk/by-label/nixos";
              fsType = "ext4";
            };
            boot.loader.grub.device = "/dev/vda";

            system.stateVersion = config.system.nixos.release;
            home-manager.users.guest.home.stateVersion = config.system.nixos.release;
          })
        ];
      };
    in
    lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
      checks.upstream-eval = pkgs.runCommand "upstream-eval" {
        # Force evaluation without making the system a build dependency.
        toplevel = builtins.unsafeDiscardStringContext system.config.system.build.toplevel.drvPath;
      } "echo \"$toplevel\" > \"$out\"";
    };
}
