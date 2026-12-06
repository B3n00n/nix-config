{ config, pkgs, ... }:

let
  prefix = "${config.home.homeDirectory}/.local/share/nexon";

  launcher = pkgs.writeShellApplication {
    name          = "nexon-launcher";
    runtimeInputs = with pkgs; [ umu-launcher findutils ];
    text = ''
      export WINEPREFIX="${prefix}"
      export PROTONPATH="${pkgs.proton-ge-bin.steamcompattool}"
      export GAMEID="umu-216150"
      mkdir -p "$WINEPREFIX"
      cd "$WINEPREFIX"

      if [ "$#" -gt 0 ]; then
        program=$(realpath "$1")
        shift
        exec umu-run "$program" "$@"
      fi

      exe=$(find "$WINEPREFIX/drive_c" -iname 'nexon_launcher.exe' -print -quit 2>/dev/null || true)
      if [ -z "$exe" ]; then
        echo "Nexon Launcher is not installed in ${prefix}." >&2
        echo "Download NexonLauncherSetup.exe from https://www.nexon.com and run:" >&2
        echo "  nexon-launcher ~/Downloads/NexonLauncherSetup.exe" >&2
        exit 1
      fi

      exec umu-run "$exe"
    '';
  };
in
{
  home.packages = [ launcher ];

  xdg.desktopEntries.nexon-launcher = {
    name        = "Nexon Launcher";
    genericName = "Game Launcher";
    comment     = "MapleStory via GE-Proton";
    exec        = "nexon-launcher";
    categories  = [ "Game" ];
  };
}
