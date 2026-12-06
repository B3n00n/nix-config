{ theme, ... }:

let
  c = theme.colors;
in
{
  programs.zathura = {
    enable = true;

    options = {
      recolor            = true;
      recolor-keephue    = true;
      recolor-lightcolor = c.background;
      recolor-darkcolor  = c.foreground;

      default-bg   = c.background;
      default-fg   = c.foreground;
      statusbar-bg = c.surface0;
      statusbar-fg = c.foreground;
      inputbar-bg  = c.surface0;
      inputbar-fg  = c.foreground;

      highlight-color        = c.yellow;
      highlight-active-color = c.primary;

      completion-bg           = c.surface0;
      completion-fg           = c.foreground;
      completion-highlight-bg = c.primary;
      completion-highlight-fg = c.background;

      notification-bg         = c.surface0;
      notification-fg         = c.foreground;
      notification-error-bg   = c.red;
      notification-error-fg   = c.background;
      notification-warning-bg = c.yellow;
      notification-warning-fg = c.background;
    };
  };
}
