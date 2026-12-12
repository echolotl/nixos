{ pkgs, ... }:

{
  users.users.echolotl = {
    isNormalUser = true;
    description = "echolotl";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
      heroic
      discord
      helium
      prismlauncher
      vscode-fhs
      godot
      thunderbird
    ];
    shell = pkgs.fish;
  };

  fonts.packages = with pkgs; [
    googlesans-code
    nerd-fonts.googlesanscode
    ibm-plex
  ];

  programs = {
    steam.enable = true;
    fish = {
      enable = true;
      interactiveShellInit = ''
        fastfetch
      '';
    };
    git = {
      enable = true;
      config = {
        user.name = "echolotl";
        user.email = "echolotl@echolotl.lol";
        init.defaultBranch = "main";
        safe.directory = [ "/etc/nixos" ];
      };
    };

    # Why are these included!!!!! I will not use them
    kde-pim = {
      enable = false;
      kmail = false;
      kontact = false;
      merkuro = false;
    };
  };

  environment.systemPackages = with pkgs; [
    haxe
    sbctl
    rustc
    cargo
    rustup
    pnpm
    gh
    bun
    gcc
    nil
    nixd
    bibata-cursors
    wineWow64Packages.stable
    github-copilot-cli
    fishPlugins.async-prompt
  ];
}
