{ self, inputs, ... }: {
  flake.nixosConfigurations.mybox = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = with self.nixosModules; [
      cli-core core
      network kmscon openssh
      mybox-configuration
    ];
  };
}
