{ lib, ... }:

{
  imports = [
    ./plasma.nix
  ];
  home = {
    username = "echolotl";
    homeDirectory = "/home/echolotl";
    stateVersion = "26.11";
  };

  programs = {
    home-manager.enable = true;
    kitty = lib.mkForce {
      enable = true;
      themeFile = "Source_Code_X";
      settings = {
        foreground = "#dddddd";
        background_opacity = "0.5";
        background_blur = 5;
        window_padding_width = 8;
        font_family = "Google Sans Code Nerd Font";
        tab_bar_style = "powerline";
        active_tab_font_style = "bold";
        inactive_tab_font_style = "normal";
        active_tab_background = "#ed33dd";
        active_tab_foreground = "#dddddd";
      };
    };
    fastfetch = {
      enable = true;
      settings = {
        logo = {
          source = "nixos";
          padding.left = 1;
          color."1" = "magenta";
          color."2" = "white";
          color."3" = "magenta";
          color."4" = "white";
          color."5" = "magenta";
          color."6" = "white";
        };
        display = {
          color = "magenta";
          key.type = "both";
        };
        modules = [
          {
            type = "title";
          }
          "break"
          {
            key = "System";
            type = "os";
          }
          {
            key = "Kernel";
            type = "kernel";
          }
          {
            key = "Shell";
            type = "shell";
          }
          {
            key = "Terminal";
            type = "terminal";
          }
          {
            key = "Desktop";
            type = "wm";
          }
          {
            key = "Uptime";
            type = "uptime";
          }
          "break"
          {
            key = "Memory";
            type = "memory";
          }
          {
            key = "Atlus";
            type = "disk";
            folders = "/";
          }
          "break"
          {
            key = "Echo";
            type = "disk";
            folders = "/mnt/echo";
            keyColor = "38;5;227";
          }
          {
            key = "Nautilus";
            type = "disk";
            folders = "/mnt/nautilus";
            keyColor = "38;5;87";
          }
          {
            key = "King";
            type = "disk";
            folders = "/mnt/king";
            keyColor = "38;5;171";
          }
          {
            key = "Orchy";
            type = "disk";
            folders = "/mnt/orchy";
            keyColor = "38;5;205";
          }
          "break"
          {
            type = "colors";
          }
        ];
      };

    };

  };

}
