{ config, ... } :
{
  # Load nvidia drivers
  services.xserver.videoDrivers = ["nvidia"];

  # Enable nvidia drivers
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;

    open = false;

    nvidiaSettings = true;

      package = config.boot.kernelPackages.nvidiaPackages.beta;
  };

  # Enable OpenGL
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
