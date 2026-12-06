# nix

My NixOS configuration, written as a flake.

Everything under `modules/` gets pulled in automatically with import-tree, so adding something new is just a matter of dropping a file in that folder. Hardware-specific bits live in `hardware/`, and inputs are pinned in `flake.lock`.

## What's in here

- `flake.nix`: the entrypoint. Inputs are nixpkgs (weekly, via FlakeHub), Determinate Nix, flake-parts, import-tree and Home Manager.
- `modules/`: the actual configuration, split into modules.
- `hardware/`: hardware configuration.

## Using it

Check that everything evaluates:

```sh
nix flake check
```

Build and switch to the configuration for a host:

```sh
sudo nixos-rebuild switch --flake .#<hostname>
```

Update the inputs:

```sh
nix flake update
```

## Adding a module

Create a `.nix` file anywhere in `modules/` and it will be picked up on the next build. No imports to wire up.
