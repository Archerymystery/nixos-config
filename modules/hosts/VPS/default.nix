{ self, inputs, ... }:
{
  flake.nixosConfigurations.VPS = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.VPSConfiguration
    ];
  };
}
