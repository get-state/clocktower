{
  flake.modules.nixos.keyboard-us = { ... }: {
    # Configure console keymap
    console.keyMap = "us";

    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

  };
}
