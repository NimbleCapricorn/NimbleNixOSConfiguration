{ pkgs, lib, ... }: {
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

  # Start these apps on login
  xdg.autostart = {
    enable = true;
    entries = [
      "${pkgs.signal-desktop}/share/applications/signal.desktop"
    ];
  };

  # Fix for Obsidian crashing under Wayland
  xdg.desktopEntries.obsidian = {
    name = "Obsidian";
    categories = ["Office"];
    icon = "obsidian";
    mimeType = ["x-scheme-handler/obsidian"];
    type = "Application";
    exec = "env WAYLAND_DISPLAY= obsidian --disable-gpu";
  };
}
