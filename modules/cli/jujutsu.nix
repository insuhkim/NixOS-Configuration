{
  flake.nixosModules.jujutsu = { inputs, config, pkgs, ... }: {
    environment.systemPackages = [
      pkgs.jjui
      (inputs.nix-wrapper-modules.wrappers.jujutsu.wrap {
        inherit pkgs;
        settings = {
          user = {
            name = config.my.username;
            email = config.my.email;
          };

          ui = {
            default-command = "log";
            diff-formatter = ":git";
          };
        };
      })
    ];
  };
}
