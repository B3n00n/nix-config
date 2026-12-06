_:
{
  imports = [
    ./hardware-configuration.nix

    ./modules/audio.nix
    ./modules/bluetooth.nix
    ./modules/boot.nix
    ./modules/devices.nix
    ./modules/docker.nix
    ./modules/fonts.nix
    ./modules/gaming.nix
    ./modules/graphics.nix
    ./modules/locale.nix
    ./modules/memory.nix
    ./modules/networking.nix
    ./modules/nix.nix
    ./modules/nix-ld.nix
    ./modules/packages.nix
    ./modules/power.nix
    ./modules/thunar.nix
    ./modules/users.nix
    ./modules/wayland.nix
  ];

  system.stateVersion = "25.11";
}
