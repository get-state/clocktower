{ ... }:
{
  flake.modules.nixos.nftables = {
    networking.firewall.checkReversePath = "loose";
  };
}
