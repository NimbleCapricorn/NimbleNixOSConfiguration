let
  email = "nimble.capricorn@gmail.com";
  name = "Nimble Capricorn";
in
{
  programs.git = {
    enable = true;
    lfs.enable = true;

    settings = {
      color.ui = true;
      core.editor = "nvim";
      credential.helper = "store";
      push.autoSetupRemote = true;

      user.name = name;
      user.email = email;
    };
  };
}
