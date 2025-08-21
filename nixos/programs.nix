{ inputs, lib, config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    vesktop
    steam
    spotify
    kdePackages.kdeconnect-kde
    gimp
    grim
    slurp
    wl-clipboard
    obsidian
    wireplumber
    xdg-desktop-portal-wlr
    kdePackages.xwaylandvideobridge
    prismlauncher
    via
    obs-studio
  ];
}
