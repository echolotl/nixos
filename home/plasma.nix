{ ... }:

let
  font = {
    family = "IBM Plex Sans";
    pointSize = 10;
  };
in
{
  programs.plasma = {
    enable = true;
    workspace = {
      lookAndFeel = "org.kde.breezedark.desktop";
      wallpaper = "/etc/nixos/assets/wallpapers/cotlawesome4.jpg";
      cursor = {
        theme = "Bibata-Modern-Classic";
        size = 22;
      };
    };
    kscreenlocker.appearance.wallpaper = "/etc/nixos/assets/wallpapers/lock.jpg";
    configFile = {
      kdeglobals.General.AccentColor = "233,58,154";
      kdeglobals.KDE.widgetStyle = "Breeze";
    };
    fonts = {
      general = font;
      menu = font;
      toolbar = font;
      windowTitle = font;

      fixedWidth = {
        family = "Google Sans Code";
        pointSize = 10;
      };
      small = {
        family = "IBM Plex Sans";
        pointSize = 8;
      };
    };
  };
}
