# nixdots/flake.nix
{
  description = "Multi-host NixOS configuration files";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hjem-impure = {
      url = "github:Rexcrazy804/hjem-impure";
      inputs.nixpkgs.follows = "";
      inputs.hjem.follows = "";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # more flakes here...
  };

  outputs = { self, nixpkgs, hjem, ... }@inputs: 
  let
    user   = "aurelio";
    config = ".nixdots";

    mkHost = { hostModule, homeModule, system ? "x86_64-linux" }:
      nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs user; };
        modules = [
          ./modules/common.nix
          hostModule

          hjem.nixosModules.default {
            hjem = {
              clobberByDefault = true;
              specialArgs = {inherit inputs user; };
              extraModules = [
                inputs.hjem-impure.hjemModules.default
              ];
              users.${user} = {
                enable = true;
                user = user;
                directory = "/home/${user}";
                impure = {
                  enable = true;
                  dotsDir = "${./dotfiles}";
                  dotsDirImpure = "/home/${user}/${config}/dotfiles";
                };
              };
            };
          }

          ./home/common.nix
          homeModule
        ];
      };
  in
  {
    nixosConfigurations = {
      desktop = mkHost {
        hostModule = ./hosts/desktop;
        homeModule = ./home/hosts/desktop.nix;
      };

      laptop = mkHost {
        hostModule = ./hosts/laptop;
        homeModule = ./home/hosts/laptop.nix;
      };

      # other machines here...
      # name = mkHost { ... };

    };
  };
}
