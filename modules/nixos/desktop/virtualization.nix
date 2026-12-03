{
  flake.modules.nixos.virtualization = { pkgs, ... }: {
    virtualisation.waydroid.enable = true;
    # Newer kernel versions may need
    virtualisation.waydroid.package = pkgs.waydroid-nftables;

    # Enable clipboard sharing

    virtualisation.podman = {
      enable = true;
      dockerCompat = true; # Creates a symlink from docker to podman
      defaultNetwork.settings.dns_enabled = true; # Required for containers under podman-compose to be able to talk to each other.
    };

  };
}
