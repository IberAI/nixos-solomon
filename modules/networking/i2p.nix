{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.solomon.networking.i2p;
in {
  config = lib.mkIf cfg.enable {
    services.i2pd = {
      enable = true;
      package = pkgs.i2pd;

      autoRestart = true;
      checkConfig = true;
      gracefulShutdown = true;

      settings = {
        # General configuration
        loglevel = "warn";
        bandwidth = 256;

        # Network
        ipv4 = true;
        ipv6 = false;

        # Privacy
        notransit = true;
        floodfill = false;
        share = 0;

        # UPnP
        upnp = {
          enabled = false;
        };

        # NTCP2 transport
        ntcp2 = {
          enabled = true;
          published = false;
          port = 0;
        };

        # SSU2 transport
        ssu2 = {
          enabled = true;
          published = false;
          port = 0;
        };

        # HTTP router console
        http = {
          enabled = true;
          address = "127.0.0.1";
          port = 7070;
          strictheaders = true;
          hostname = "127.0.0.1";
        };

        # HTTP proxy
        httpproxy = {
          enabled = true;
          address = "127.0.0.1";
          port = 4444;
        };

        # SOCKS proxy
        socksproxy = {
          enabled = true;
          address = "127.0.0.1";
          port = 4447;
          outproxy = "";
        };

        # SAM API
        sam = {
          enabled = true;
          address = "127.0.0.1";
          port = 7656;
        };

        # I2CP API
        i2cp = {
          enabled = true;
          address = "127.0.0.1";
          port = 7654;
        };
      };
    };

    environment.systemPackages = [
      pkgs.i2pd
    ];
  };
}
