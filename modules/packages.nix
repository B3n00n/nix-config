{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    wget git gh btop fastfetch tree
    unzip zip p7zip unrar
    adwaita-icon-theme
    brightnessctl pavucontrol
  ];
}
