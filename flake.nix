{
  description = "NixOS configuration for mr2 with Home Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Home Manager follows nixpkgs
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations = {
      mr2 = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";

        modules = [
          ./configuration.nix

          # Enable home-manager as a NixOS module
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            # Link your Home Manager config
            home-manager.users.mr2 = import ./home/mr2.nix;
          }
        ];
      };
    };
  };
}

