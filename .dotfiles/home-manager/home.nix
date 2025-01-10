{ pkgs, username, ... }:
let
  homeDirectory = "/home/${username}";
in
{
  imports = [
    ./dconf.nix
    ./git.nix
    ./packages.nix
    ./sh.nix
    ./theme.nix
    ./nixvim.nix
  ];

  nix = {
    package = pkgs.nix;
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      warn-dirty = false;
    };
  };

  home = {
    inherit username homeDirectory;

    sessionVariables = {
      NIXPKGS_ALLOW_UNFREE = "1";
      MOZ_ENABLE_WAYLAND = "0"; # Disable Wayland for Firefox until crashing is fixed
    };

    sessionPath = [
      "$HOME/.local/bin"
    ];
  };

  home.stateVersion = "23.05";
}
