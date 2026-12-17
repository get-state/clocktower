{ ... }:

{
  flake.modules.nixos.tnode-hardware = ../../../hardware/tnode.nix;
  flake.modules.nixos.tnode-disk = ../../../hardware/btrfs.nix;
}
