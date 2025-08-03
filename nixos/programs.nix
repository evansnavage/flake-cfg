{ inputs, lib, config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    vesktop
    steam
    spotifyd
    spotify-player
    kdePackages.kdeconnect-kde
  ];
}
