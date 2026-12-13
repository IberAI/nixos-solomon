{
  pkgs,
  profile,
  ...
}: {
  networking = {
    inherit (profile) hostName;

    networkmanager = {
      enable = true;

      plugins = with pkgs; [
        networkmanager-openconnect
      ];
    };

    firewall = {
      enable = true;
      allowedTCPPorts = [22000];
      allowedUDPPorts = [22000 21027];
    };
  };
}
