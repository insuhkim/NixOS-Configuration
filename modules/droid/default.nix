{
  self,
  inputs,
  lib,
  flake-parts-lib,
  ...
}:
{
  options.flake = flake-parts-lib.mkSubmoduleOptions {
    nixOnDroidModules = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.unspecified;
      default = { };
    };
  };

  config.flake.nixOnDroidConfigurations.default = inputs.nix-on-droid.lib.nixOnDroidConfiguration {
    pkgs = import inputs.nixpkgs-stable { system = "aarch64-linux"; };
    modules = with self.nixOnDroidModules; [
      droid
      termux
    ];
  };
}
