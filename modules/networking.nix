{ vars, ... }:
{
  networking = {
    hostName              = vars.hostname;
    networkmanager.enable = true;

    firewall = {
      allowedTCPPorts      = [ 8000 8080 43555 ];
      allowedTCPPortRanges = [ { from = 43571; to = 43573; } ];
      allowedUDPPorts      = [ 6454 7777 27717 ];
    };
  };

  programs.nm-applet.enable = true;
}
