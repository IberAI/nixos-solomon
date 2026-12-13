_: {
  services.syncthing = {
    enable = true;

    user = "solomon";
    group = "users";

    dataDir = "/home/solomon";
    configDir = "/home/solomon/.config/syncthing";

    openDefaultPorts = true;

    settings = {
      devices = {
        "KeePass LXC" = {
          id = "GVFDOMH-TCWZESO-UN4KFQH-JS6BIAD-A6AQQIO-7JL2TAV-ZZMDTU4-WZKTBQL";

          addresses = [
            "tcp://10.127.25.184:22000"
          ];
        };
      };

      folders = {
        "default" = {
          label = "KeePassXC";

          path = "/home/solomon/Documents/Passwords";

          type = "sendreceive";

          devices = ["KeePass LXC"];

          ignorePerms = false;

          versioning = {
            type = "staggered";
            params = {
              maxAge = "31536000";
            };
          };
        };
      };

      options = {
        globalAnnounceEnabled = false;
        relaysEnabled = false;
        natEnabled = false;
        localAnnounceEnabled = true;
      };

      gui.address = "127.0.0.1:8384";
    };
  };

  networking.firewall = {
    allowedTCPPorts = [22000];
    allowedUDPPorts = [22000 21027];
  };
}
