{ theme, ... }:

let
  c = theme.colors;
  inherit (theme) hyprRgb hyprRgba;

  label = attrs: {
    monitor     = "";
    halign      = "center";
    valign      = "center";
    font_family = theme.fonts.sansSerif;
    color       = hyprRgb c.foreground;
  } // attrs;
in
{
  programs.hyprlock = {
    enable = true;

    settings = {
      general = {
        hide_cursor        = true;
        ignore_empty_input = true;
        immediate_render   = true;
      };

      animations = {
        enabled   = true;
        bezier    = [ "easeOutQuint, 0.23, 1, 0.32, 1" ];
        animation = [
          "fadeIn, 1, 5, easeOutQuint"
          "fadeOut, 1, 5, easeOutQuint"
          "inputFieldDots, 1, 2, easeOutQuint"
        ];
      };

      background = [
        {
          monitor     = "";
          path        = "screenshot";
          blur_passes = 3;
          blur_size   = 8;
          brightness  = 0.6;
          contrast    = 0.9;
          vibrancy    = 0.17;
          noise       = 0.0117;
        }
      ];

      label = [
        (label {
          text        = "$TIME";
          font_family = theme.fonts.monospace;
          font_size   = 110;
          position    = "0, 190";
        })
        (label {
          text      = ''cmd[update:60000] date +"%A, %-d %B"'';
          color     = hyprRgb c.primary;
          font_size = 20;
          position  = "0, 95";
        })
        (label {
          text      = "$LAYOUT";
          color     = hyprRgb c.comment;
          font_size = 11;
          position  = "0, -95";
        })
        (label {
          text      = ''cmd[update:2000] playerctl metadata --format "󰎆   {{ artist }} - {{ title }}" 2>/dev/null'';
          color     = hyprRgb c.green;
          font_size = 13;
          position  = "0, 40";
          valign    = "bottom";
        })
      ];

      input-field = [
        {
          monitor           = "";
          size              = "340, 54";
          position          = "0, -40";
          halign            = "center";
          valign            = "center";
          rounding          = -1;
          outline_thickness = theme.border.width;
          outer_color       = hyprRgb c.primary;
          inner_color       = hyprRgba c.surface0 "ee";
          font_color        = hyprRgb c.foreground;
          font_family       = theme.fonts.sansSerif;
          check_color       = hyprRgb c.green;
          fail_color        = hyprRgb c.red;
          capslock_color    = hyprRgb c.yellow;
          dots_size         = 0.25;
          dots_spacing      = 0.4;
          dots_center       = true;
          fade_on_empty     = false;
          placeholder_text  = "<span foreground='##${builtins.substring 1 6 c.comment}'>Password…</span>";
          fail_text         = "<i>$FAIL ($ATTEMPTS)</i>";
          shadow_passes     = 2;
          shadow_size       = 6;
        }
      ];
    };
  };
}
