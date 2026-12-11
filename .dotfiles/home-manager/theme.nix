{ pkgs, inputs, ... }:

{
  home = {
    packages = with pkgs; [
      font-awesome
      fira-code
      adw-gtk3
      nerd-fonts.fira-code
      morewaita-icon-theme 
    ];

  };

  # Let fontconfig find fonts installed through home.packages
  fonts.fontconfig.enable = true;

  gtk = {
    enable = true;
    theme.name = "adw-gtk3-dark";
    iconTheme.name = "MoreWaita";
    gtk3.extraCss = ''
      headerbar, .titlebar,
      .csd:not(.popup):not(tooltip):not(messagedialog) decoration{
        border-radius: 0;
      }
    '';
    gtk4.extraCss = ''
      window.messagedialog .response-area > button,
      window.dialog.message .dialog-action-area > button,
      .background.csd{
        border-radius: 0;
      }
    '';
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
    style.name = "adwaita-dark";
  };
}
