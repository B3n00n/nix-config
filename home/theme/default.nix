{ lib, pkgs, vars, ... }:
{
  _module.args.theme = import ./resolve.nix { inherit lib pkgs; name = vars.theme; };
}
