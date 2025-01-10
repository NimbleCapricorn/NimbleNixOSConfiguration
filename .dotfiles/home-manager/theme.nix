{ pkgs, inputs, ... }:
let
  moreWaita = pkgs.stdenv.mkDerivation {
    name = "MoreWaita";
    src = inputs.more-waita;
    installPhase = ''
      mkdir -p $out/share/icons
      mv * $out/share/icons
    '';
  };
in
{
  home = {
    packages = with pkgs; [
      font-awesome
      papirus-icon-theme
      fira-code
      adw-gtk3
      nerd-fonts.fira-code
      moreWaita
    ];

    file = {
      ".local/share/fonts" = {
        recursive = true;
	source = "${pkgs.nerd-fonts.fira-code}/share/fonts/truetype/NerdFonts";
      };
      ".fonts" = {
        recursive = true;
	source = "${pkgs.nerd-fonts.fira-code}/share/fonts/truetype/NerdFonts";
      };
      ".config/gkt-4.0/gtk.css" = {
        text = ''
	  window.messagedialog .response-area > button,
	  window.dialog.message .dialog-action-area > button,
	  .background.csd{
	    border-radius: 0;
	  }
	'';
      };
      ".local/share/icons/MoreWaita" = {
        source = "${moreWaita}/share/icons";
      };
    };
  };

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
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk";
    style.name = "adwaita-dark";
  };
}
