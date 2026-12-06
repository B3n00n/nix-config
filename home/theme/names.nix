{ lib }:
map (lib.removeSuffix ".nix") (builtins.attrNames (builtins.readDir ./palettes))
