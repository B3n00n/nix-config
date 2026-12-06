{ lib, ... }:

let
  inherit (lib) mkOption types;

  str     = mkOption { type = types.str; };
  package = mkOption { type = types.package; };
  attr    = options: mkOption { type = types.submodule { inherit options; }; };
  strs    = fields: attr (lib.genAttrs fields (_: str));
in
{
  options = {
    dark      = mkOption { type = types.bool; };
    wallpaper = mkOption { type = types.path; };

    fonts = attr {
      monospace = str;
      sansSerif = str;
      terminal  = str;
      size      = attr { normal = mkOption { type = types.ints.positive; }; };
    };

    border = attr {
      width  = mkOption { type = types.ints.positive; };
      radius = mkOption { type = types.ints.unsigned; };
    };

    cursor = attr {
      name = str;
      inherit package;
      size = mkOption { type = types.ints.positive; };
    };

    colors = strs [
      "background" "foreground"
      "primary" "primaryLight"
      "red" "yellow" "green" "cyan" "blue" "purple"
      "surface0" "surface1" "surface2"
      "comment" "lightCyan" "lightGreen"
    ];

    terminal = strs [
      "black"   "brightBlack"
      "red"     "brightRed"
      "green"   "brightGreen"
      "yellow"  "brightYellow"
      "blue"    "brightBlue"
      "magenta" "brightMagenta"
      "cyan"    "brightCyan"
      "white"   "brightWhite"
    ];

    apps = attr {
      neovim = attr {
        colorscheme = str;
        lualine     = str;
        plugin      = package;
      };
      spicetify = attr {
        theme       = mkOption { type = types.attrs; };
        colorScheme = str;
      };
      vscode = attr {
        colorTheme = str;
        extension  = package;
      };
      gtk = attr {
        themeName    = str;
        themePackage = package;
        iconName     = str;
        iconPackage  = package;
      };
    };
  };
}
