let
  email = "david@horvath.engineer";
  name = "David Horvath";
in
{
  programs.git = {
    enable = true;
    lfs.enable = true;
    extraConfig = {
      color.ui = true;
      core.editor = "nvim";
      credential.helper = "store";
      push.autoSetupRemote = true;
    };
    userEmail = email;
    userName = name;
  };
}
