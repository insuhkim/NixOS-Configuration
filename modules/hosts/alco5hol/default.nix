{ self, inputs, ... }: {
  flake.nixosConfigurations.alco5hol = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = with self.nixosModules; [
      gui
      cli-full
      desktop
      systems
      alco5hol-configuration
    ];
  };
}
