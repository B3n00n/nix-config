{ pkgs, ... }:
{
  programs.thunar = {
    enable  = true;
    plugins = with pkgs; [ thunar-archive-plugin thunar-volman ];
  };

  services = {
    gvfs.enable    = true;
    tumbler.enable = true;
  };

  environment.systemPackages = with pkgs; [
    xfce4-exo
    xarchiver
    ffmpegthumbnailer
  ];
}
