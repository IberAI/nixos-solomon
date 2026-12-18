_: {
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      auto-optimise-store = true;
      max-jobs = 4;
      cores = 4;

      # Preserve build information
      keep-outputs = true;
      keep-derivations = true;

      # Logging
      log-lines = 50;
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 10d";
    };

    optimise = {
      automatic = true;
      dates = ["weekly"];
    };
  };

  nixpkgs.config.allowUnfree = true;
}
