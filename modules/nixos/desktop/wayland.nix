{
  flake.modules.nixos.wayland = { pkgs, ... }: {

    programs.hyprland.enable = true;
    programs.hyprlock.enable = true;
    services.hypridle.enable = true;

    # Enable the X11 windowing system.
    services.xserver.enable = true;

    programs.dms-shell.enable = true;
    services.displayManager.dms-greeter = {
      enable = true;
      compositor.name = "hyprland"; # Or "hyprland" or "sway"
    };

    # Needed for dms
    services.upower.enable = true;
    hardware.brillo.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
    };

  };
}
