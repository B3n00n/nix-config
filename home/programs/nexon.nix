{
  config,
  pkgs,
  ...
}:

let
  prefix = "${config.home.homeDirectory}/.local/share/nexon";

  nexonLauncher = pkgs.writeShellApplication {
    name = "nexon-launcher";
    runtimeInputs = with pkgs; [
      umu-launcher
      findutils
    ];
    text = ''
      export WINEPREFIX="${prefix}"
      export PROTONPATH="${pkgs.proton-ge-bin.steamcompattool}"
      export GAMEID="umu-216150"
      mkdir -p "$WINEPREFIX"

      # Any argument is run as a Windows program in the prefix (e.g. the installer)
      if [ "$#" -gt 0 ]; then
        program=$(realpath "$1")
        shift
        cd "$WINEPREFIX"
        exec umu-run "$program" "$@"
      fi

      # The container can't enter arbitrary host dirs like /etc
      cd "$WINEPREFIX"

      launcher=$(find "$WINEPREFIX/drive_c" -iname 'nexon_launcher.exe' -print -quit 2>/dev/null || true)
      if [ -z "$launcher" ]; then
        echo "Nexon Launcher is not installed in ${prefix}." >&2
        echo "Download NexonLauncherSetup.exe from https://www.nexon.com and run:" >&2
        echo "  nexon-launcher ~/Downloads/NexonLauncherSetup.exe" >&2
        exit 1
      fi

      exec umu-run "$launcher"
    '';
  };
in
{
  home.packages = [ nexonLauncher ];

  xdg.desktopEntries.nexon-launcher = {
    name = "Nexon Launcher";
    genericName = "Game Launcher";
    comment = "MapleStory via GE-Proton";
    exec = "nexon-launcher";
    terminal = false;
    type = "Application";
    categories = [ "Game" ];
  };
}
