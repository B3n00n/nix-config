{ config, lib, pkgs, vars, ... }:

let
  script = name: runtimeInputs: runtimeEnv: pkgs.writeShellApplication {
    inherit name runtimeInputs runtimeEnv;
    text = builtins.readFile ./scripts/${name}.sh;
  };

  palettes = import ./theme/names.nix { inherit lib; };
in
{
  home.packages = with pkgs; [
    (script "screenshot" [ grim slurp wl-clipboard libnotify coreutils ] {
      SCREENSHOT_DIR = config.xdg.userDirs.pictures;
    })

    (script "power-menu" [ rofi hyprland systemd ] { })

    (script "theme-switcher" [ rofi libnotify gnused ] {
      FLAKE         = "/etc/nixos";
      THEMES        = lib.concatStringsSep " " palettes;
      CURRENT_THEME = vars.theme;
    })
  ];
}
