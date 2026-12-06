{ config, lib, ... }:

let
  qs = "${lib.getExe' config.programs.quickshell.package "qs"} -c ${config.programs.quickshell.activeConfig}";
in
{
  services.hypridle = {
    enable = true;

    settings = {
      general = {
        lock_cmd         = "${qs} ipc call lock lock || pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd  = "hyprctl dispatch 'hl.dsp.dpms({ action = \"on\" })'";
      };

      listener = [
        { timeout = 300; on-timeout = "loginctl lock-session"; }
      ];
    };
  };
}
