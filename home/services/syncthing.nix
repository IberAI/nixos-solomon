{...}: {
  services.syncthing = {
    enable = true;

    settings = {
      devices = {
        "KeePass LXC" = {
          id = "GVFDOMH-TCWZESO-UN4KFQH-JS6BIAD-A6AQQIO-7JL2TAV-WZKTBQL";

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
    };
  };
}
