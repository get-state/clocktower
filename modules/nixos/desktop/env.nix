{
  flake.modules.nixos.env = { pkgs, ... }: {

    environment.variables.EDITOR = "nvim";

    environment.shells = [
      pkgs.nushell
    ];

    # Set your time zone.
    time.timeZone = "Asia/Bahrain";

    # Select internationalisation properties.
    i18n.defaultLocale = "en_GB.UTF-8";

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_GB.UTF-8";
      LC_IDENTIFICATION = "en_GB.UTF-8";
      LC_MEASUREMENT = "en_GB.UTF-8";
      LC_MONETARY = "en_GB.UTF-8";
      LC_NAME = "en_GB.UTF-8";
      LC_NUMERIC = "en_GB.UTF-8";
      LC_PAPER = "en_GB.UTF-8";
      LC_TELEPHONE = "en_GB.UTF-8";
      LC_TIME = "en_GB.UTF-8";
    };

    # List packages installed in system profile. To search, run:
    # $ nix search wget
    environment.systemPackages = with pkgs; [
      #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
      #  wget
      neovim
      alacritty
      rofi
      brillo
      wireguard-tools
      bibata-cursors
      hyprlandPlugins.hy3
      wl-clipboard
      podman-compose
      pulsemixer
      git
    ];

    # Install firefox.
    programs.firefox.enable = true;

    # Install steam.
    programs.steam.enable = true;
    
    programs.gamescope.enable = true;

    services.fwupd.enable = true;
  };
}
