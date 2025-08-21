{ inputs, lib, config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [ pwvucontrol wireplumber ];
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true; # if not already enabled
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
    jack.enable = true;
    extraConfig = {
      pipewire."99-silent-bell.conf" = {
        "context.properties" = { "module.x11.bell" = false; };
      };
    };
  };
}
