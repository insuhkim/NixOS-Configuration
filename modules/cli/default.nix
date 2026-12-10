{ self, ... }: {
  flake.nixosModules.cli-full = {
    imports = with self.nixosModules; [ cli-core cli-util cli-toys ];
  };
}
