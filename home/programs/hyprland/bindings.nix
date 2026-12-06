{ config, lib, vars, ... }:

let
  lua = lib.generators.mkLuaInline;
  mod = "ALT";

  bind = keys: dispatcher: opts: { _args = [ keys (lua dispatcher) ] ++ lib.optional (opts != { }) opts; };
  run  = keys: command: opts: bind keys "hl.dsp.exec_cmd(${builtins.toJSON command})" opts;
  exec = keys: command: run keys command { };
  key  = ws: toString (lib.mod ws 10);

  qs         = "${lib.getExe' config.programs.quickshell.package "qs"} -c ${config.programs.quickshell.activeConfig}";
  brightness = step: "brightnessctl -e4 -n2 set ${step} && ${qs} ipc call brightness refresh";

  clipboard = "cliphist list | rofi -dmenu -theme menu -p Clipboard -display-columns 2 -theme-str 'window { width: 640px; } listview { lines: 10; }' | cliphist decode | wl-copy";
in
{
  wayland.windowManager.hyprland.settings.bind = [
    (exec "${mod} + RETURN"    vars.apps.terminal)
    (exec "${mod} + F"         vars.apps.fileManager)
    (exec "${mod} + B"         vars.apps.browser)
    (exec "${mod} + BACKSLASH" "rofi -show drun")
    (exec "${mod} + D"         "discord")
    (exec "${mod} + V"         "code")
    (exec "${mod} + S"         "spotify")
    (exec "${mod} + C"         clipboard)
    (exec "${mod} + L"         "loginctl lock-session")
    (exec "${mod} + SHIFT + S" "screenshot")
    (exec "${mod} + SHIFT + T" "theme-switcher")

    (bind "${mod} + Q"     "hl.dsp.window.close()"                         { })
    (bind "${mod} + W"     ''hl.dsp.window.fullscreen({ mode = "maximized" })'' { })
    (bind "${mod} + T"     ''hl.dsp.layout("togglesplit")''                { })
    (bind "${mod} + SPACE" "hl.dsp.window.float()"                         { })

    (bind "${mod} + E"         ''hl.dsp.window.move({ workspace = "special:magic" })'' { })
    (bind "${mod} + SHIFT + E" ''hl.dsp.workspace.toggle_special("magic")''          { })

    (bind "${mod} + left"  ''hl.dsp.focus({ direction = "left" })''  { })
    (bind "${mod} + right" ''hl.dsp.focus({ direction = "right" })'' { })
    (bind "${mod} + up"    ''hl.dsp.focus({ direction = "up" })''    { })
    (bind "${mod} + down"  ''hl.dsp.focus({ direction = "down" })''  { })

    (bind "${mod} + CTRL + left"  ''hl.dsp.workspace.move({ monitor = "l" })'' { })
    (bind "${mod} + CTRL + right" ''hl.dsp.workspace.move({ monitor = "r" })'' { })

    (bind "${mod} + mouse_down" ''hl.dsp.focus({ workspace = "e+1" })'' { })
    (bind "${mod} + mouse_up"   ''hl.dsp.focus({ workspace = "e-1" })'' { })

    (bind "${mod} + mouse:272" "hl.dsp.window.drag()"   { mouse = true; })
    (bind "${mod} + mouse:273" "hl.dsp.window.resize()" { mouse = true; })

    (run "XF86AudioRaiseVolume"  "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+" { locked = true; repeating = true; })
    (run "XF86AudioLowerVolume"  "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"      { locked = true; repeating = true; })
    (run "XF86MonBrightnessUp"   (brightness "5%+")                               { locked = true; repeating = true; })
    (run "XF86MonBrightnessDown" (brightness "5%-")                               { locked = true; repeating = true; })
    (run "XF86AudioMute"         "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"     { locked = true; })
    (run "XF86AudioMicMute"      "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"   { locked = true; })
    (run "XF86AudioNext"         "playerctl next"                                 { locked = true; })
    (run "XF86AudioPause"        "playerctl play-pause"                           { locked = true; })
    (run "XF86AudioPlay"         "playerctl play-pause"                           { locked = true; })
    (run "XF86AudioPrev"         "playerctl previous"                             { locked = true; })
  ]
  ++ map (ws: bind "${mod} + ${key ws}"         "hl.dsp.focus({ workspace = ${toString ws} })"       { }) (lib.range 1 10)
  ++ map (ws: bind "${mod} + SHIFT + ${key ws}" "hl.dsp.window.move({ workspace = ${toString ws} })" { }) (lib.range 1 10);
}
