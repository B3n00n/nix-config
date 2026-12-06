{ pkgs, ... }:
{
  programs.nix-ld = {
    enable    = true;
    libraries = with pkgs; [
      libx11 libxcursor libxrandr libxinerama libxi libxext libxfixes
      wayland libxkbcommon libdecor
      libGL vulkan-loader
      alsa-lib libpulseaudio
      icu dbus fontconfig freetype
    ];
  };
}
