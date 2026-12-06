{ theme, ... }:

let
  c = theme.colors;

  palette = theme.cssRootVars {
    "--my-bg"       = c.background;
    "--my-fg"       = c.foreground;
    "--my-primary"  = c.primary;
    "--my-surface0" = c.surface0;
    "--my-surface1" = c.surface1;
    "--my-surface2" = c.surface2;
    "--my-comment"  = c.comment;
  };

  withPalette = path: palette + "\n" + builtins.readFile path;
in
{
  programs.firefox = {
    enable = true;

    profiles.default = {
      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets"       = true;
        "browser.newtabpage.activity-stream.showSponsored"         = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "ui.key.menuAccessKey"                                      = 0;
        "ui.key.menuAccessKeyFocuses"                               = false;
      };

      userChrome  = withPalette ./userChrome.css;
      userContent = withPalette ./userContent.css;
    };
  };
}
