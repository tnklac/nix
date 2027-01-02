{
  description = "NixOS multi-host flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprland.url = "github:hyprwm/Hyprland";
    zalo-for-linux = {
      url = "github:VN-Linux-Family/zalo-for-linux";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      mkHost = {
        hostName,
        hostPath,
        username ? "cyme",
        system ? "x86_64-linux",
      }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs hostName username; };
          modules = [
            ./modules/nixos/default.nix
            inputs.home-manager.nixosModules.default
            (hostPath + "/configuration.nix")
            {
              home-manager.users.${username} = import (hostPath + "/home.nix");
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        cyme-asus = mkHost {
          hostName = "cyme-asus";
          hostPath = ./hosts/asus-tuf-f15;
        };

        # To deploy on a new machine, create hosts/<name>/{configuration,hardware-configuration,home}.nix
        # and register it here:
        # new-host = mkHost {
        #   hostName = "new-host";
        #   hostPath = ./hosts/new-host;
        # };
      };
    };
}
