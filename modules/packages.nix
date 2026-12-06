{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    wget gh btop fastfetch tree
    unzip zip p7zip unrar
    adwaita-icon-theme
    brightnessctl pavucontrol
  ];
}
