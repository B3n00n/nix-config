{ lib, pkgs, inputs, vars, ... }:

let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  _module.args = {
    inherit spicePkgs;
    theme = import ./resolve.nix { inherit lib pkgs spicePkgs; name = vars.theme; };
  };
}
