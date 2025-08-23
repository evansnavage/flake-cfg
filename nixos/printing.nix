{ inputs, lib, config, pkgs, ... }: {
  services.printing = {
    enable = true;
    logLevel = "debug";
    drivers = with pkgs; [ hplip hplipWithPlugin cups-filters cups-browsed ];
  };
}
