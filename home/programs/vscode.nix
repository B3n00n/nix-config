{ lib, pkgs, theme, ... }:

let
  dotnetHost = "${pkgs.dotnet-aspnetcore_10}/share/dotnet/dotnet";

  generatedDirs = [ "**/.direnv" "**/target" "**/result" "**/Library" "**/Temp" "**/obj" ];
  excluded      = lib.genAttrs generatedDirs (_: true);
in
{
  programs.vscode = {
    enable               = true;
    mutableExtensionsDir = false;

    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        theme.apps.vscode.extension

        vscode-icons-team.vscode-icons
        jnoortheen.nix-ide
        rust-lang.rust-analyzer
        mkhl.direnv

        ms-dotnettools.vscode-dotnet-runtime
        ms-dotnettools.csharp
        ms-dotnettools.vscodeintellicode-csharp
        ms-dotnettools.csdevkit
        visualstudiotoolsforunity.vstuc
      ];

      userSettings = {
        "workbench.colorTheme" = theme.apps.vscode.colorTheme;
        "workbench.iconTheme"  = "vscode-icons";

        "editor.fontFamily" = "'${theme.fonts.monospace}', monospace";
        "editor.fontSize"   = theme.fonts.size.normal + 2;

        "editor.formatOnSave" = true;
        "editor.tabSize"      = 2;
        "editor.wordWrap"     = "on";

        "files.autoSave"               = "afterDelay";
        "files.trimTrailingWhitespace" = true;
        "files.watcherExclude"         = excluded;
        "search.exclude"               = excluded;
        "search.followSymlinks"        = false;

        "dotnetAcquisitionExtension.sharedExistingDotnetPath" = dotnetHost;

        "nix.enableLanguageServer" = true;
      };
    };
  };
}
