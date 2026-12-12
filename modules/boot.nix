{ config, pkgs, ... }:

{
  boot = {
    supportedFilesystems = [ "ntfs" ];
    kernelModules = [ "uinput" ];
    extraModulePackages = with config.boot.kernelPackages; [ xpadneo ];
    extraModprobeConfig = ''
      options bluetooth disable_ertm=Y
    '';

    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = false;
      limine = {
        enable = true;
        maxGenerations = 5; # don't explode
        secureBoot = {
          enable = true;
          autoGenerateKeys = true;
        };

        # Add the Windows drive to the list
        extraEntries = ''
          /Windows
            protocol: efi_chainload
            image_path: uuid(827C-0C5D):/EFI/Microsoft/Boot/bootmgfw.efi
        '';
        style.wallpapers = [ ../assets/wallpapers/boot.png ];
      };
    };

    # For the Plymouth boot screen
    plymouth.enable = true;
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    kernelPackages = pkgs.linuxPackages_latest; # Use latest kernel.
  };
}
