{ lib, pkgs, name }:

let
  defaults = {
    fonts = {
      monospace   = "JetBrains Mono";
      sansSerif   = "Noto Sans";
      icons       = "Symbols Nerd Font";
      size.normal = 11;
    };
    border = { width = 2; radius = 10; };
    cursor = { name = "Bibata-Modern-Ice"; package = pkgs.bibata-cursors; size = 24; };
  };

  palette = lib.evalModules {
    modules = [
      ./schema.nix
      { config = lib.mapAttrsRecursiveCond (set: !lib.isDerivation set) (_: lib.mkDefault) defaults; }
      { config = import ./palettes/${name}.nix { inherit pkgs; }; }
    ];
  };
in
palette.config // import ./helpers.nix
