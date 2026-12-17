{ self, inputs, ... }:

{
  flake.nixosConfigurations.TohsakaNode = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";

    specialArgs = { inherit inputs; };

    modules = [
      inputs.determinate.nixosModules.default
      inputs.disko.nixosModules.disko
      inputs.home-manager.nixosModules.home-manager

      inputs.self.modules.nixos.workstation
      inputs.self.modules.nixos.ananicy
      inputs.self.modules.nixos.tnode-hardware
      inputs.self.modules.nixos.tnode-disk

      {

       hardware.bluetooth.enable = true;
      }

      {
        networking.hostName = "TohsakaNode";

        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;

          extraSpecialArgs = {
            inherit inputs;
          };

          users.mazin = {
            imports = [
              inputs.self.modules.homeManager.myhome
            ];
          };
        };

        system.stateVersion = "26.05";
      }
    ];
  };
}
