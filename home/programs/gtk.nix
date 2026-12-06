{ theme, ... }:

let
  c = theme.colors;

  extraConfig = {
    gtk-application-prefer-dark-theme = theme.dark;
    gtk-decoration-layout             = "menu:close";
  };

  gtk3Css = theme.cssDefineColors {
    theme_bg_color          = c.background;
    theme_fg_color          = c.foreground;
    theme_base_color        = c.surface1;
    theme_text_color        = c.foreground;
    theme_selected_bg_color = c.primary;
    theme_selected_fg_color = c.background;
    insensitive_bg_color    = c.surface0;
    insensitive_fg_color    = c.comment;
    borders                 = c.surface2;
    warning_color           = c.yellow;
    error_color             = c.red;
    success_color           = c.green;
  };

  gtk4Css = theme.cssDefineColors {
    theme_bg_color     = c.background;
    theme_fg_color     = c.foreground;
    accent_bg_color    = c.primary;
    accent_fg_color    = c.background;
    window_bg_color    = c.background;
    window_fg_color    = c.foreground;
    view_bg_color      = c.background;
    view_fg_color      = c.foreground;
    headerbar_bg_color = c.surface0;
    headerbar_fg_color = c.foreground;
    card_bg_color      = c.surface1;
    card_fg_color      = c.foreground;
    popover_bg_color   = c.surface0;
    popover_fg_color   = c.foreground;
    dialog_bg_color    = c.surface0;
    dialog_fg_color    = c.foreground;
    sidebar_bg_color   = c.surface0;
    sidebar_fg_color   = c.foreground;
    warning_bg_color   = c.yellow;
    warning_fg_color   = c.background;
    error_bg_color     = c.red;
    error_fg_color     = c.background;
    success_bg_color   = c.green;
    success_fg_color   = c.background;
  };
in
{
  gtk = {
    enable = true;

    theme = {
      name    = theme.apps.gtk.themeName;
      package = theme.apps.gtk.themePackage;
    };

    iconTheme = {
      name    = theme.apps.gtk.iconName;
      package = theme.apps.gtk.iconPackage;
    };

    font = {
      name = theme.fonts.sansSerif;
      size = theme.fonts.size.normal;
    };

    gtk3 = { inherit extraConfig; extraCss = gtk3Css; };
    gtk4 = { inherit extraConfig; extraCss = gtk4Css; };
  };

  home.pointerCursor = {
    inherit (theme.cursor) name package size;
    gtk.enable        = true;
    hyprcursor.enable = true;
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = if theme.dark then "prefer-dark" else "default";

  qt = {
    enable             = true;
    platformTheme.name = "gtk3";
  };
}
