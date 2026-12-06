{ lib, pkgs, spicePkgs, name }:

let
  defaults = {
    fonts = {
      monospace   = "JetBrains Mono";
      sansSerif   = "Noto Sans";
      terminal    = "JetBrains Mono";
      size.normal = 11;
    };
    border = { width = 2; radius = 10; };
    cursor = { name = "Bibata-Modern-Ice"; package = pkgs.bibata-cursors; size = 24; };
  };

  palette = lib.evalModules {
    modules = [
      ./schema.nix
      { config = lib.mapAttrsRecursiveCond (set: !lib.isDerivation set) (_: lib.mkDefault) defaults; }
      { config = import ./palettes/${name}.nix { inherit pkgs spicePkgs; }; }
    ];
  };
in
palette.config // import ./helpers.nix
