{ config, pkgs, ... }:

{
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true; # For Steam, specifically
    };

    # NVIDIA!!!
    nvidia = {
      modesetting.enable = true;
      open = false;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };

    # bklue tooth
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };

    # Controller and drawing tablet support
    xpadneo.enable = true;
    opentabletdriver.enable = true;
    uinput.enable = true;
  };


}
