{
  flake.modules.nixos.kernel = { pkgs, ... }: {
    # Use latest kernel.
    boot.kernelPackages = pkgs.linuxPackages_latest;

    # Enable zram
    zramSwap = {
      enable = true;
      algorithm = "zstd";
    };

    services.fwupd.enable = true;

  };
}
