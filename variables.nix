{ lib, ... }:

let
  inherit (lib) mkOption types;

  str  = mkOption { type = types.str; };
  attr = options: mkOption { type = types.submodule { inherit options; }; };

  palettes = map (lib.removeSuffix ".nix") (builtins.attrNames (builtins.readDir ./home/theme/palettes));
in
{
  options = {
    hostname = str;
    timezone = str;
    locale   = str;
    theme    = mkOption { type = types.enum palettes; };

    user = attr {
      username = str;
      email    = str;
    };

    hardware = attr {
      monitors = attr {
        laptop = str;
        center = str;
        left   = str;
      };
      gpu = attr {
        intelBusId  = str;
        nvidiaBusId = str;
      };
    };

    apps = attr {
      terminal    = str;
      browser     = str;
      fileManager = str;
    };
  };

  config = {
    hostname = "B3n00n";
    timezone = "Asia/Jerusalem";
    locale   = "en_US.UTF-8";
    theme    = "dracula";

    user = {
      username = "benoon";
      email    = "benbahar321@gmail.com";
    };

    hardware = {
      monitors = {
        laptop = "eDP-1";
        center = "DP-3";
        left   = "DP-4";
      };
      gpu = {
        intelBusId  = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
      };
    };

    apps = {
      terminal    = "kitty";
      browser     = "firefox";
      fileManager = "thunar";
    };
  };
}
