{ lib, pkgs, theme, vars, ... }:

let
  str = builtins.toJSON;
  cmd = args: "[${lib.concatMapStringsSep ", " str args}]";
  sh  = script: cmd [ "${pkgs.bash}/bin/sh" "-c" script ];
  cat = "${pkgs.coreutils}/bin/cat";

  singleton = name: declarations: pkgs.writeText "${name}.qml" ''
    pragma Singleton
    import QtQuick
    import Quickshell

    Singleton {
    ${lib.concatMapStrings (line: "    ${line}\n") declarations}}
  '';

  themeQml = singleton "Theme" (
    lib.mapAttrsToList (name: hex: "readonly property color ${name}: ${str hex}") theme.colors
    ++ [
      "readonly property string sans: ${str theme.fonts.sansSerif}"
      "readonly property string mono: ${str theme.fonts.monospace}"
      "readonly property string iconFont: ${str theme.fonts.icons}"
      "readonly property int radius: ${toString theme.border.radius}"
      "readonly property url wallpaper: ${str "file://${theme.wallpaper}"}"
      "function alpha(c, a) { return Qt.rgba(c.r, c.g, c.b, a); }"
    ]
  );

  cavaConfig = pkgs.writeText "cava.conf" (lib.generators.toINI { } {
    general   = { framerate = 30; bars = 8; };
    input     = { method = "pipewire"; };
    output    = {
      method          = "raw";
      raw_target      = "/dev/stdout";
      data_format     = "ascii";
      ascii_max_range = 100;
      bar_delimiter   = 59;
      frame_delimiter = 10;
    };
    smoothing = { noise_reduction = 70; };
  });

  programsQml = singleton "Programs" [
    "readonly property var audioMixer: ${cmd [ (lib.getExe pkgs.pavucontrol) ]}"
    "readonly property var bluetoothManager: ${cmd [ "${pkgs.blueman}/bin/blueman-manager" ]}"
    "readonly property var networkEditor: ${cmd [ "${pkgs.networkmanagerapplet}/bin/nm-connection-editor" ]}"
    "readonly property var systemMonitor: ${cmd [ vars.apps.terminal "-e" (lib.getExe pkgs.btop) ]}"
    "readonly property var powerMenu: ${cmd [ "power-menu" ]}"
    "readonly property var visualizer: ${cmd [ (lib.getExe pkgs.cava) "-p" "${cavaConfig}" ]}"
    "readonly property var capsLockState: ${sh "${cat} /sys/class/leds/*::capslock/brightness"}"
    "readonly property var backlight: ${sh ''for d in /sys/class/backlight/*; do [ -e "$d" ] && echo "$d $(${cat} "$d/max_brightness")"; break; done''}"
    "readonly property var thermalZone: ${sh ''for z in /sys/class/thermal/thermal_zone*; do [ "$(${cat} "$z/type")" = x86_pkg_temp ] && echo "$z/temp" && break; done; true''}"
    "readonly property var routeSource: ${cmd [ "${pkgs.iproute2}/bin/ip" "-4" "-o" "route" "get" "1.1.1.1" ]}"
  ];

  lockGif = pkgs.runCommand "lock.gif" { nativeBuildInputs = [ pkgs.imagemagick ]; } ''
    magick ${../../../assets/gifs/snorlax-sleep.gif} \
      \( -clone 5-7 -fill ${lib.escapeShellArg theme.colors.foreground} -opaque "#000000" \) \
      -delete 5-7 gif:$out
  '';

  shellConfig = pkgs.runCommand "quickshell-config" { } ''
    cp -r ${./shell} $out
    chmod -R u+w $out
    cp ${themeQml} $out/config/Theme.qml
    cp ${programsQml} $out/config/Programs.qml
    mkdir $out/assets
    cp ${lockGif} $out/assets/lock.gif
  '';
in
{
  programs.quickshell = {
    enable          = true;
    configs.default = shellConfig;
    activeConfig    = "default";
    systemd.enable  = true;
  };

  systemd.user.services.quickshell.Unit.X-Restart-Triggers = [ "${shellConfig}" ];
}
