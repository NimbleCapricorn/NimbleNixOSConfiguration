{ pkgs, username, hostname, ... }: {
  imports = [
    /etc/nixos/hardware-configuration.nix
    ./locale.nix
    ./nvidia.nix
    ./mounts.nix
    ./audio.nix
    ./gnome.nix
  ];

  boot = {
    tmp.cleanOnBoot = true;
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };

  networking = {
    hostName = "${hostname}";
    networkmanager = {
      enable = true;
      wifi.powersave = false;
    };
    firewall = {
      allowedTCPPorts = [ 25565 ];
      allowedUDPPorts = [ 25565 ];
    };
  };

  users.users.${username} = {
    isNormalUser = true;
    description = "Nimble Capricorn";
    extraGroups = [
      "networkmanager"
      "wheel"
      "audio"
    ];
    shell = pkgs.zsh;
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings = {
    experimental-features = "nix-command flakes";
    auto-optimise-store = true;
  };
  
  nixpkgs.config.permittedInsecurePackages = [
      "beekeeper-studio-5.2.12"
  ];
  
  

  programs = {
    dconf.enable = true;
    zsh.enable = true;
    gnupg.agent.enable = true;
    steam = {
      enable = true;
      localNetworkGameTransfers.openFirewall = true;
    };
  };

  hardware.gpgSmartcards.enable = true;

  environment.systemPackages = with pkgs; [
    home-manager
    neovim
    git
    wget
  ];

  services = {

    # Enable printing and network discovery
    printing.enable = true;

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    prowlarr = {
    enable = true;
    openFirewall = true;
    };

  };
  virtualisation = {
    podman = {
      enable = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };

  services.yubikey-agent.enable = true;

  system.stateVersion = "25.05";

  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = false;
  
}
