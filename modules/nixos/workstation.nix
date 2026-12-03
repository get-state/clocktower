{
  flake.modules.nixos.workstation =
    { inputs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        inputs.flake-parts.flakeModules.modules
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

        #Other rvices
        gpg
        nftables
      ];
    };
}
