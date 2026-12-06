{ pkgs, theme, ... }:

let
  dotnetHost = "${pkgs.dotnet-aspnetcore_10}/share/dotnet/dotnet";

  dotnetExtensions =
    (with pkgs.vscode-extensions.ms-dotnettools; [
      vscode-dotnet-runtime
      csharp
      vscodeintellicode-csharp
      csdevkit
    ])
    ++ [ pkgs.vscode-extensions.visualstudiotoolsforunity.vstuc ];

  generatedDirs = [ "**/.direnv" "**/target" "**/result" "**/Library" "**/Temp" "**/obj" ];
  excluded      = builtins.listToAttrs (map (glob: { name = glob; value = true; }) generatedDirs);
in
{
  programs.vscode = {
    enable               = true;
    mutableExtensionsDir = false;

    profiles.default = {
      extensions = [
        theme.apps.vscode.extension

        pkgs.vscode-extensions.vscode-icons-team.vscode-icons
        pkgs.vscode-extensions.jnoortheen.nix-ide
        pkgs.vscode-extensions.rust-lang.rust-analyzer
        pkgs.vscode-extensions.mkhl.direnv
      ]
      ++ dotnetExtensions;

      userSettings = {
        "workbench.colorTheme" = theme.apps.vscode.colorTheme;
        "workbench.iconTheme"  = "vscode-icons";

        "editor.fontFamily"              = "'${theme.fonts.monospace}', monospace";
        "editor.fontSize"                = theme.fonts.size.normal + 2;
        "terminal.integrated.fontFamily" = "'${theme.fonts.terminal}'";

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
        "nix.serverPath"           = "nixd";
        "nix.formatterPath"        = "nixfmt";
      };
    };
  };
}
