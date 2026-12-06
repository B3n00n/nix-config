{ pkgs, vars, ... }:
{
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open               = true;
    nvidiaSettings     = false;

    powerManagement = {
      enable      = true;
      finegrained = true;
    };

    prime = {
      offload = {
        enable           = true;
        enableOffloadCmd = true;
      };
      intelBusId  = vars.hardware.gpu.intelBusId;
      nvidiaBusId = vars.hardware.gpu.nvidiaBusId;
    };
  };

  hardware.graphics = {
    enable        = true;
    enable32Bit   = true;
    extraPackages = with pkgs; [ intel-media-driver vpl-gpu-rt ];
  };

  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
}
