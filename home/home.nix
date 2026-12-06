{ pkgs, inputs, vars, ... }:
{
  imports = [
    ./theme

    ./programs/direnv.nix
    ./programs/firefox
    ./programs/git.nix
    ./programs/gtk.nix
    ./programs/hypridle.nix
    ./programs/hyprland
    ./programs/hyprlock.nix
    ./programs/hyprpaper.nix
    ./programs/kitty.nix
    ./programs/neovim
    ./programs/nexon.nix
    ./programs/pokemmo.nix
    ./programs/quickshell
    ./programs/rofi.nix
    ./programs/rustdesk.nix
    ./programs/spicetify.nix
    ./programs/vscode.nix
    ./programs/zathura.nix
    ./programs/zsh.nix

    ./scripts.nix
    ./templates.nix
    ./xdg.nix
  ];

  home = {
    stateVersion = "26.05";

    sessionVariables.TERMINAL = vars.apps.terminal;

    packages = with pkgs; [
      inputs.claude-code-nix.packages.${stdenv.hostPlatform.system}.claude-code
      nixd
      nixfmt

      discord
      mpv
      playerctl

      android-studio
      arduino-ide
      godot_4_7
      plasticscm-client-complete
      (unityhub.override { extraLibs = p: [ p.harfbuzz ]; })
      tiled

      libreoffice
      drawing
      proton-vpn

      imv
      wl-clipboard
    ];
  };
}
