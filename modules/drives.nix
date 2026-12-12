{ ... }:

{
  # Each drive is named after one of my characters
  fileSystems = {
    # Echo, the games drive
    "/mnt/echo" = {
      device = "/dev/disk/by-uuid/C0A61990A61987D4";
      fsType = "ntfs3";
      options = [ "nofail" "uid=1000" ];
    };
    # Orchy, the storage drive
    "/mnt/orchy" = {
      device = "/dev/disk/by-uuid/CCEAAE27EAAE0DB0";
      fsType = "ntfs3";
      options = [ "nofail" "uid=1000" ];
    };
    # Nautilus, the other partition on /
    "/mnt/nautilus" = {
      device = "/dev/disk/by-uuid/8CEAA9C6EAA9ACC0";
      fsType = "ntfs3";
      options = [ "nofail" "uid=1000" ];
    };
    # King, the Windows C:/ drive
    "/mnt/king" = {
      device = "/dev/disk/by-uuid/5026253926252208";
      fsType = "ntfs3";
      options = [ "nofail" "uid=1000" ];
    };
  };
}
