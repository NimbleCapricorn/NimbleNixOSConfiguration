{
  description = "Dave's Very Basic System Config With Nimble's spins on it";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }@inputs:
  let
    username = "nimble";
    system = "x86_64-linux";
    hostname = "nimlePC";

    pkgs = import nixpkgs {
      inherit system;

      config.allowUnfree = true;
    };

  in {
    nixosConfigurations."${hostname}" = nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs username hostname system;
      };

      modules = [
        { nixpkgs.config.allowUnfree = true; }
        ./nixos/configuration.nix
      ];
    };

    homeConfigurations."${username}" =
      home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        extraSpecialArgs = {
          inherit inputs username;
        };

        modules = [
          ./home-manager/home.nix
          inputs.nixvim.homeManagerModules.nixvim
        ];
      };
  };
}
