{
  description = "Dave's Very Basic System Config With Nimble's spins on it";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # No nixpkgs follows: nixvim is tested against its own pinned nixpkgs
    # (https://nix-community.github.io/nixvim/user-guide/install.html#accessing-nixvim).
    nixvim.url = "github:nix-community/nixvim";
  };

  outputs = { nixpkgs, home-manager, ... }@inputs:
  let
    username = "nimble";
    system = "x86_64-linux";
    hostname = "nimlePC";

    pkgs = import nixpkgs {
      inherit system;

      config = {
        allowUnfree = true;
        # Rider 2026.2.4 has CVE-2026-111497 and CVE-2026-114938
        # (https://github.com/NixOS/nixpkgs/issues/590447), fixed in
        # 2026.3.0.2. The entry only matches this exact version, so it
        # stops applying once nixpkgs updates Rider; remove it then.
        permittedInsecurePackages = [
          "rider-2026.2.4"
        ];
      };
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
          inputs.nixvim.homeModules.nixvim
        ];
      };
  };
}
