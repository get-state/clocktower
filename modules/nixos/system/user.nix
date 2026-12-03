{
  flake.modules.nixos.user = { pkgs, ... }: {
    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users."mazin" = {
      isNormalUser = true;
      description = "Mazin";
      shell = pkgs.bash;
      extraGroups = [
        "networkmanager"
        "wheel"
        "video"
        "podman"
      ];
      # packages = with pkgs; [
      # #  thunderbird
      # ];
    };
  };
}
