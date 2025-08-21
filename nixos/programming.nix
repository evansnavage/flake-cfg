{ inputs, lib, config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # JS
    nodejs_24
    # Python
    python314
    # Java
    jdk
    maven
    # Rust
    rustup
    # Go
    go
  ];
}
