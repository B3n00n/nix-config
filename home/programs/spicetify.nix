{ inputs, theme, spicePkgs, ... }:
{
  imports = [ inputs.spicetify-nix.homeManagerModules.default ];

  programs.spicetify = {
    enable      = true;
    theme       = theme.apps.spicetify.theme;
    colorScheme = theme.apps.spicetify.colorScheme;

    enabledExtensions = with spicePkgs.extensions; [
      adblock
      hidePodcasts
      shuffle
      playlistIcons
      fullAppDisplay
    ];

    enabledCustomApps = with spicePkgs.apps; [
      lyricsPlus
      newReleases
    ];
  };
}
