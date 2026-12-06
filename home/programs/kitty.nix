{ theme, ... }:

let
  c = theme.colors;
  t = theme.terminal;
in
{
  programs.kitty = {
    enable = true;

    font = {
      name = theme.fonts.monospace;
      size = theme.fonts.size.normal;
    };

    settings = {
      confirm_os_window_close = 0;
      cursor_blink_interval   = 0;
      scrollback_lines        = 10000;
      window_padding_width    = 4;
      tab_bar_style           = "powerline";

      inherit (c) foreground background;
      selection_foreground = c.background;
      selection_background = c.primary;
      cursor               = c.foreground;
      cursor_text_color    = c.background;
      url_color            = c.blue;

      color0  = t.black;    color8  = t.brightBlack;
      color1  = t.red;      color9  = t.brightRed;
      color2  = t.green;    color10 = t.brightGreen;
      color3  = t.yellow;   color11 = t.brightYellow;
      color4  = t.blue;     color12 = t.brightBlue;
      color5  = t.magenta;  color13 = t.brightMagenta;
      color6  = t.cyan;     color14 = t.brightCyan;
      color7  = t.white;    color15 = t.brightWhite;
    };
  };
}
