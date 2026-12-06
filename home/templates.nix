{ lib, ... }:

let
  templates = {
    "Empty.txt".text   = "\n";
    "Document.md".text = "\n";
    "Data.json".text   = "{\n\n}\n";
    "Module.nix".text  = "{ config, lib, pkgs, ... }:\n{\n\n}\n";

    "Script.sh" = {
      executable = true;
      text = ''
        #!/usr/bin/env bash
        set -euo pipefail

      '';
    };

    "Script.py" = {
      executable = true;
      text = ''
        #!/usr/bin/env python3

        def main() -> None:
            pass


        if __name__ == "__main__":
            main()
      '';
    };
  };
in
{
  home.file = lib.mapAttrs' (name: lib.nameValuePair "Templates/${name}") templates;
}
