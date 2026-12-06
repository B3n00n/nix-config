_:
{
  nix = {
    channel.enable = false;

    settings.experimental-features = [ "nix-command" "flakes" ];

    gc = {
      automatic = true;
      dates     = [ "weekly" ];
      options   = "--delete-older-than 30d";
    };

    optimise = {
      automatic = true;
      dates     = [ "weekly" ];
    };
  };

  nixpkgs.config.allowUnfree = true;

  nixpkgs.overlays = [
    (_: prev: {
      yt-dlp = prev.yt-dlp.override { jsRuntime = prev.nodejs; };
    })
  ];
}
