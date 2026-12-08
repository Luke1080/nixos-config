{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen.url = "github:0xc000022070/zen-browser-flake";
    luciole.url = "github:noctalia-dev/luciole";
    millennium.url = "github:re1n0/nixos-millennium";
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations = {
      vm = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./common.nix
          ./hosts/vm
          home-manager.nixosModules.home-manager
          inputs.millennium.nixosModules.default
        ];
      };

      desktop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./common.nix
          ./hosts/desktop
          home-manager.nixosModules.home-manager
          inputs.millennium.nixosModules.default
        ];
      };
    };
  };
}
