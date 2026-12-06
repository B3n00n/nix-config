{ pkgs, spicePkgs }:
{
  dark      = true;
  wallpaper = ../../../assets/wallpapers/dracula.jpg;

  fonts = {
    monospace = "Fira Code";
    terminal  = "Fira Code";
  };

  colors = {
    background   = "#282a36";
    foreground   = "#f8f8f2";
    primary      = "#bd93f9";
    primaryLight = "#d6acff";

    red    = "#ff5555";
    yellow = "#f1fa8c";
    green  = "#50fa7b";
    cyan   = "#8be9fd";
    blue   = "#6272a4";
    purple = "#bd93f9";

    surface0 = "#21222c";
    surface1 = "#44475a";
    surface2 = "#6272a4";

    comment    = "#6272a4";
    lightCyan  = "#8be9fd";
    lightGreen = "#50fa7b";
  };

  terminal = {
    black   = "#21222c";  brightBlack   = "#6272a4";
    red     = "#ff5555";  brightRed     = "#ff6e6e";
    green   = "#50fa7b";  brightGreen   = "#69ff94";
    yellow  = "#f1fa8c";  brightYellow  = "#ffffa5";
    blue    = "#bd93f9";  brightBlue    = "#d6acff";
    magenta = "#ff79c6";  brightMagenta = "#ff92df";
    cyan    = "#8be9fd";  brightCyan    = "#a4ffff";
    white   = "#f8f8f2";  brightWhite   = "#ffffff";
  };

  apps = {
    neovim = {
      colorscheme = "dracula";
      lualine     = "dracula";
      plugin      = pkgs.vimPlugins.dracula-nvim;
    };
    spicetify = {
      theme       = spicePkgs.themes.text;
      colorScheme = "Dracula";
    };
    vscode = {
      colorTheme = "Dracula Theme";
      extension  = pkgs.vscode-extensions.dracula-theme.theme-dracula;
    };
    gtk = {
      themeName    = "Dracula";
      themePackage = pkgs.dracula-theme;
      iconName     = "Dracula";
      iconPackage  = pkgs.dracula-icon-theme;
    };
  };
}
