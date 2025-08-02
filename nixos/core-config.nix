{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    # Meta
    nixfmt
    # Font
    noto-fonts-emoji
    font-awesome
    nerd-fonts.agave
    # WM
    hyprland
    # Basic
    alacritty
    vscode-fhs
    git
    firefox
    btop
  ];
}
