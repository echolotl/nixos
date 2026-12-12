{ ... }:

{
  # Everything is broken up into individual modules for readability (it gets long)
  imports = [
    ./hardware-configuration.nix
    ./modules/boot.nix
    ./modules/desktop.nix
    ./modules/drives.nix
    ./modules/hardware.nix
    ./modules/pkgs.nix
  ];

  nix = {
    # kill john lennon
    gc = {
      automatic = true;
      options = "--delete-older-than 7d";
    };

    # for flakes
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  networking = {
    hostName = "echolotl-nixo";
    wireless.enable = true;
    networkmanager.enable = true;
  };

  time.timeZone = "America/Chicago";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
  };

  services = {
    tailscale = {
      enable = true;
      useRoutingFeatures = "client";
    };
    croc.enable = true; # sure
  };

  documentation.nixos.enable = false;
  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.11";
}
