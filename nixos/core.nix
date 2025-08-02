{ inputs, lib, config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # Meta
    nixfmt
    # WM
    hyprland
    xwayland
    # Basic
    alacritty
    vscode-fhs
    git
    firefox
    btop
    # Shell
    fish
    fishPlugins.z
    fishPlugins.tide
    fishPlugins.sponge
    fishPlugins.transient-fish
    fishPlugins.puffer
    fishPlugins.plugin-sudope
    fishPlugins.pisces
  ];
  fonts.packages = with pkgs; [
    noto-fonts-emoji
    font-awesome
    noto-fonts
    fira-code
    nerd-fonts.agave
  ];
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  # Enable Fish on Login; Avoid problems with Fish as Login Shell
  programs.bash = {
    initExtra = ''
      if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
      then
        shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
        exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
      fi
    '';
  };

}
