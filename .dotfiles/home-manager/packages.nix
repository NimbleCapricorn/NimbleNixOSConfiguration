{ pkgs, lib, ... }: let
  autostartPrograms = [ pkgs.signal-desktop ];
in {
  home.packages = with pkgs; [
    # GUI
    gimp
    inkscape
    mpv
    love
    #jellyfin-mpv-shim
    obsidian
    evince
    onlyoffice-desktopeditors
    signal-desktop
    mumble
    #anki
    kdePackages.filelight
    glade
    #beekeeper-studio
    bitwarden-desktop
    prismlauncher
    #path-of-building
    #wireshark
    openscad
    freecad
    koboldcpp
    zulip
    #ungoogled-chromium
    #tuba
    keepassxc
    lutris
    qbittorrent
    tor-browser


    # Jetbrains
    #jetbrains.idea-community
    jetbrains.rust-rover
    #jetbrains.clion
    #jetbrains.goland
    #jetbrains.datagrip
    jetbrains.rider
    jetbrains.webstorm

    # Tools
    bat
    ffmpeg
    zip
    unzip
    comma
    zsh-powerlevel10k
    just
    wl-clipboard
    pavucontrol
    imagemagick
    tio
    yubikey-manager
    vlc
    music-assistant
    #kicad-unstable
    #freecad
    #prowlarr
    #davinci-resolve
  ];

  # Terminal
  programs.ghostty.enable = true;

  programs.firefox.enable = true;

  # Create autostart entries
  home.file = builtins.listToAttrs (map
    (pkg:
      {
        name = ".config/autostart/" + pkg.pname + ".desktop";
        value =
          if pkg ? desktopItem then {
            # Application has a desktopItem entry. 
            # Assume that it was made with makeDesktopEntry, which exposes a
            # text attribute with the contents of the .desktop file
            text = pkg.desktopItem.text;
          } else {
            # Application does *not* have a desktopItem entry. Try to find a
            # matching .desktop name in /share/apaplications
            source = (pkg + "/share/applications/" + pkg.pname + ".desktop");
          };
      })
    autostartPrograms);

  # Fix for Obsidian crashing under Wayland
  xdg.desktopEntries.obsidian = {
    name = "Obsidian";
    categories = ["Office"];
    icon = "obsidian";
    mimeType = ["x-scheme-handler/obsidian"];
    type = "Application";
    exec = "env WAYLAND_DISPLAY= obsidian --disable-gpu";
  };
  nixpkgs.config.permittedInsecurePackages = [
              "electron-39.8.10"
  ];
}
