# nixdots/flake.nix
{
  description = "Multi-host NixOS configuration files";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # sable-next = {
    #   url = "git+https://git.sable.moe/SableClient/sable-next";
    #   # inputs.nixpkgs.follows = "nixpkgs";
    # };

    # more flakes here...
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations = {

      desktop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/desktop
          ./modules/common.nix
        ];
      };

      laptop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/laptop
          ./modules/common.nix
        ];
      };

      # other machines here...

    };
  };
}
    # let user = "aurelio";
    #
    # mkHost = { hostModule, homeModule, system ? "x86_64-linux" }:
    #   nixpkgs.lib.nixosSystem {
    #     inherit system;
    #     specialArgs= { inherit inputs user; };
    #     modules = [
    #       ./modules/shared.nix
    #       hostModule
    #       home-manager.nixosModules.home-manager
    #       {
    #         home-manager = {
    #           useGlobalPkgs = true;
    #           useUserPackages = true;
    #           extraSpecialArgs = { inherit inputs user; };
    #           users.${user} = {
    #             imports = [
    #               ./home/common.nix
    #               homeModule
    #             ];
    #           };
    #         };
    #       }
    #     ];
    #   };
    # in
    # {
    #   nixosConfigurations = {
    #     desktop = mkHost {
    #       hostModule = ./hosts/desktop;
    #       homeModule = ./home/hosts/desktop.nix;
    #     };
    #     laptop = mkHost {
    #       hostModule = ./hosts/laptop;
    #       homeModule = ./home/hosts/laptop.nix;
    #     };
    #   };
    # };
