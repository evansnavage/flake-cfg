{ inputs, lib, config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # System
    xdg-utils
    nix-index
    networkmanager
    # Meta
    nixfmt
    nix-search
    # WM
    hyprland
    xwayland
    rofi
    nwg-look
    waybar
    wttrbar
    hyprpaper
    dunst
    # Basic
    alacritty
    vscode-fhs
    git
    firefox
    btop
    nvtopPackages.nvidia
    # Shell
    fzf
    zoxide
    fish
    fishPlugins.sponge
    fishPlugins.transient-fish
    fishPlugins.puffer
    fishPlugins.plugin-sudope
    fishPlugins.pisces
    fishPlugins.tide
    # Theme
    orchis-theme
    tela-circle-icon-theme
    # Hardware
    vulkan-tools
    # Compression
    p7zip
    unrar
  ];
  fonts.packages = with pkgs; [
    noto-fonts-emoji
    font-awesome
    noto-fonts
    fira-code
    nerd-fonts.agave
  ];
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  programs.fish.enable = true;
  users.defaultUserShell = pkgs.fish;
  programs.command-not-found.enable = false;
  programs.bash.interactiveShellInit = ''
    source ${pkgs.nix-index}/etc/profile.d/command-not-found.sh
  '';
  networking.networkmanager.enable = true;
}
