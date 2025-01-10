{ pkgs, ... }:
{
  environment = {
    systemPackages = with pkgs; [
      adwaita-icon-theme
      nautilus
      gnome-calculator
      gnome-calendar
      gnome-system-monitor
      gnome-control-center
      dconf-editor
    ]++ (with pkgs.gnomeExtensions; [
      clipboard-indicator
    ]);

    gnome.excludePackages = (with pkgs; [
      gnome-weather
      gnome-text-editor
      gnome-console
      gnome-photos
      gnome-tour
      gnome-connections
      pulseaudio
      gedit # text editor
      cheese # webcam tool
      epiphany # web browser
      geary # email reader
      evince # document viewer
      totem # video player
      yelp # Help view
      gnome-font-viewer
      gnome-music
      gnome-characters
      tali # poker game
      iagno # go game
      hitori # sudoku game
      atomix # puzzle game
      gnome-contacts
      gnome-initial-setup
      gnome-shell-extensions
      gnome-maps
    ]);
  };

  services = {
    gvfs.enable = true;
    tumbler.enable = true;
    xserver = {
      enable = true;
      displayManager.gdm.enable = true;
      desktopManager.gnome.enable = true;
      excludePackages = [ pkgs.xterm ];
    };
  };

  environment.sessionVariables = {
    # Enable wayland for electron apps
    NIXOS_OZONE_WL = "1";
  };
}
