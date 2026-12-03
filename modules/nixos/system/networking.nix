{
  flake.modules.nixos.networking = { ... }: {
    # Enable networking
    networking.networkmanager.enable = true;
    networking.networkmanager.wifi.backend = "iwd";

    networking.firewall.checkReversePath = "loose";
  };
}
