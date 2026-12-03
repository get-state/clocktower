{ self, inputs, ... }:

{
  flake.nixosConfigurations.Avalon = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";

    specialArgs = { inherit inputs; };

    modules = [
      inputs.determinate.nixosModules.default
      inputs.home-manager.nixosModules.home-manager

      inputs.self.modules.nixos.workstation
      inputs.self.modules.nixos.avalon-hardware

      {
        networking.hostName = "Avalon";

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
