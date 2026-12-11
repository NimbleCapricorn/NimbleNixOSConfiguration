let
  email = "nimble.capricorn@gmail.com";
  name = "Nimble Capricorn";
in
{
  programs.git.settings = {
    enable = true;
    lfs.enable = true;
    color.ui = true;
    core.editor = "nvim";
    credential.helper = "store";
    push.autoSetupRemote = true;
    
    user.name	= name;
    user.email = email;
    };
}
