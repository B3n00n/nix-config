{ pkgs, ... }:

let
  rustdesk = pkgs.symlinkJoin {
    name = "rustdesk-xwayland";
    paths = [ pkgs.rustdesk ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/rustdesk --set GDK_BACKEND x11
    '';
  };
in
{
  home.packages = [ rustdesk ];
}
