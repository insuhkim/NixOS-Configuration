{ self, inputs, ... }: {
  flake.nixosConfigurations.dadbox = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = with self.nixosModules; [
      cli-core
      core
      network
      dadbox-configuration
      kde fcitx5 fonts
    ];
  };
}
