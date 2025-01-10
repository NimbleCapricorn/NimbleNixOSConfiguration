{ lib, pkgs, ... }: with lib.hm.gvariant; {
  dconf.settings = {
    # Configure keyboard with US layout and Hungarian characters with right alt and right control
    "org/gnome/desktop/input-sources" = {
      sources = [ (mkTuple [ "xkb" "us+altgr-intl" "hu" ]) ];
      xkb-options = [ "lv3:ralt_switch" "compose:rctrl" "grp:win_space_toggle" ];
    };

    # Disable screen blank
    "org/gnome/desktop/session" = {
      idle-delay = mkUint32 0;
    };

    # Set focused window when the cursor enters
    "org/gnome/desktop/wm/preferences" = {
      focus-mode = "sloppy";
    };

    # Shell extensions and favorite apps
    "org/gnome/shell" = {
      disable-user-extensions = false;
      enabled-extensions = [
	pkgs.gnomeExtensions.clipboard-indicator.extensionUuid
      ];
      favorite-apps = [
        "firefox.desktop"
        "org.gnome.Nautilus.desktop"
        "steam.desktop"
        "obsidian.desktop"
      ];
    };

    # Setup custom keybinds
    "org/gnome/settings-daemon/plugins/media-keys" = {
      custom-keybindings = [ "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/" ];
    };

    # Terminal shortcut
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
      binding = "<Control><Alt>t";
      command = "ghostty";
      name = "Ghostty";
    };
  };
}
