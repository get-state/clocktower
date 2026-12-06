{
  flake.modules.nixos.workstation =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        # System
        kernel
        boot
        keyboard-us
        networking
        user
        nix-settings

        # Syemwide Desktop and environment
        audio
        env
        printing
        virtualization
        wayland

        #Other services
        gpg
        nftables
	tailscale
      ];
    };
}
