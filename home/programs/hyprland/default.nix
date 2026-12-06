{ config, lib, pkgs, theme, vars, ... }:

let
  c = theme.colors;
  inherit (theme) hyprRgba;
  monitors = vars.hardware.monitors;

  call  = args: { _args = args; };
  curve = name: p1: p2: call [ name { type = "bezier"; points = [ p1 p2 ]; } ];
  anim  = leaf: speed: bezier: style: { inherit leaf speed bezier; enabled = true; } // lib.optionalAttrs (style != null) { inherit style; };
  layer = namespace: effects: { match.namespace = namespace; } // effects;
in
{
  imports = [ ./bindings.nix ];

  wayland.windowManager.hyprland = {
    enable     = true;
    configType = "lua";

    systemd.variables = [ "--all" ];

    settings = {
      monitor = [
        { output = monitors.left;   mode = "1920x1080@165"; position = "-3840x0"; scale = 1; }
        { output = monitors.center; mode = "1920x1080@165"; position = "-1920x0"; scale = 1; }
        { output = monitors.laptop; mode = "preferred";     position = "0x0";     scale = 1; }
        { output = "";              mode = "preferred";     position = "auto";    scale = 1; }
      ];

      env = lib.mapAttrsToList (name: value: call [ name (toString value) ]) config.home.sessionVariables;

      config = {
        general = {
          gaps_out    = 10;
          border_size = theme.border.width;
          col = {
            active_border   = { colors = [ (hyprRgba c.primary "ee") (hyprRgba c.primaryLight "ee") ]; angle = 45; };
            inactive_border = hyprRgba c.surface2 "aa";
          };
        };

        decoration = {
          rounding     = theme.border.radius;
          shadow.color = hyprRgba c.background "ee";
          blur.size    = 3;
        };

        dwindle.preserve_split = true;

        misc = {
          force_default_wallpaper  = 0;
          disable_hyprland_logo    = true;
          disable_splash_rendering = true;
        };

        input = {
          kb_layout  = "us,il";
          kb_options = "grp:win_space_toggle";
        };
      };

      curve = [
        (curve "easeOutQuint"   [ 0.23 1 ]    [ 0.32 1 ])
        (curve "easeInOutCubic" [ 0.65 0.05 ] [ 0.36 1 ])
        (curve "linear"         [ 0 0 ]       [ 1 1 ])
        (curve "almostLinear"   [ 0.5 0.5 ]   [ 0.75 1 ])
        (curve "quick"          [ 0.15 0 ]    [ 0.1 1 ])
      ];

      animation = [
        (anim "global"        10   "default"      null)
        (anim "border"        5.39 "easeOutQuint" null)
        (anim "windows"       4.79 "easeOutQuint" null)
        (anim "windowsIn"     4.1  "easeOutQuint" "popin 87%")
        (anim "windowsOut"    1.49 "linear"       "popin 87%")
        (anim "fadeIn"        1.73 "almostLinear" null)
        (anim "fadeOut"       1.46 "almostLinear" null)
        (anim "fade"          3.03 "quick"        null)
        (anim "layers"        3.81 "easeOutQuint" null)
        (anim "layersIn"      4    "easeOutQuint" "fade")
        (anim "layersOut"     1.5  "linear"       "fade")
        (anim "fadeLayersIn"  1.79 "almostLinear" null)
        (anim "fadeLayersOut" 1.39 "almostLinear" null)
        (anim "workspaces"    1.94 "almostLinear" "fade")
        (anim "workspacesIn"  1.21 "almostLinear" "fade")
        (anim "workspacesOut" 1.94 "almostLinear" "fade")
        (anim "zoomFactor"    7    "quick"        null)
      ];

      layer_rule = [
        (layer "^(rofi)$"                       { blur = true; ignore_alpha = 0.3; animation = "popin 90%"; })
        (layer "^(quickshell:.*)$"              { blur = true; blur_popups = true; ignore_alpha = 0.3; })
        (layer "^(quickshell:(osd|toasts))$"    { no_anim = true; })
      ];

      window_rule = [
        { match.class = ".*"; suppress_event = "maximize"; }
        {
          match    = { class = "^$"; title = "^$"; xwayland = true; float = true; fullscreen = false; pin = false; };
          no_focus = true;
        }
      ];

      gesture = { fingers = 3; direction = "horizontal"; action = "workspace"; };
    };
  };

  services = {
    hyprpolkitagent.enable = true;
    cliphist = {
      enable      = true;
      allowImages = true;
    };
  };

  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
}
