{ pkgs, spicePkgs }:
{
  dark      = true;
  wallpaper = ../../../assets/wallpapers/tokyonight.jpg;

  colors = {
    background   = "#1a1b26";
    foreground   = "#c0caf5";
    primary      = "#33ccff";
    primaryLight = "#7dcfff";

    red    = "#f7768e";
    yellow = "#e0af68";
    green  = "#00ff99";
    cyan   = "#33ccff";
    blue   = "#7aa2f7";
    purple = "#bb9af7";

    surface0 = "#1f2335";
    surface1 = "#24283b";
    surface2 = "#414868";

    comment    = "#565f89";
    lightCyan  = "#7dcfff";
    lightGreen = "#9ece6a";
  };

  terminal = {
    black   = "#15161e";  brightBlack   = "#414868";
    red     = "#f7768e";  brightRed     = "#f7768e";
    green   = "#9ece6a";  brightGreen   = "#9ece6a";
    yellow  = "#e0af68";  brightYellow  = "#e0af68";
    blue    = "#7aa2f7";  brightBlue    = "#7aa2f7";
    magenta = "#bb9af7";  brightMagenta = "#bb9af7";
    cyan    = "#7dcfff";  brightCyan    = "#7dcfff";
    white   = "#a9b1d6";  brightWhite   = "#c0caf5";
  };

  apps = {
    neovim = {
      colorscheme = "tokyonight-night";
      lualine     = "tokyonight";
      plugin      = pkgs.vimPlugins.tokyonight-nvim;
    };
    spicetify = {
      theme       = spicePkgs.themes.text;
      colorScheme = "TokyoNight";
    };
    vscode = {
      colorTheme = "Tokyo Night";
      extension  = pkgs.vscode-extensions.enkia.tokyo-night;
    };
    gtk = {
      themeName    = "Tokyonight-Dark";
      themePackage = pkgs.tokyonight-gtk-theme;
      iconName     = "Papirus-Dark";
      iconPackage  = pkgs.papirus-icon-theme;
    };
  };
}
