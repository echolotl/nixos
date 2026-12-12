{ pkgs, ... }:

{
  services = {
    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        variant = "";
      };
      videoDrivers = [ "nvidia" ]; # NVIDIA!!!
      excludePackages = [ pkgs.xterm ]; # kill xterm
    };

    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;
    printing.enable = true;
    pulseaudio.enable = false; # pipewire clears
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };

  security.rtkit.enable = true;
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    konsole
    discover
    qrca
  ];
}
