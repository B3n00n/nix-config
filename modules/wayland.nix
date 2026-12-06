{ config, lib, pkgs, vars, ... }:

let
  hyprland = "${lib.getExe' config.programs.hyprland.package "start-hyprland"} --path ${config.security.wrapperDir}/Hyprland";
in
{
  programs.hyprland.enable = true;

  security.pam.services = {
    hyprlock   = { };
    quickshell = { };
  };

  services.greetd = {
    enable = true;
    settings = {
      initial_session = {
        command = hyprland;
        user    = vars.user.username;
      };
      default_session.command = "${lib.getExe' pkgs.greetd "agreety"} --cmd '${hyprland}'";
    };
  };
}
