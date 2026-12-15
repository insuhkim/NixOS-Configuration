{
  flake.nixosModules.nixtools = { inputs, pkgs, ... }: {
    imports = [ inputs.nix-index-database.nixosModules.default ];
    programs.nix-index-database.comma.enable = true;
    programs.devenv.enable = true;
    programs.nh.enable = true;

    environment.systemPackages = with pkgs; [
      statix nixd nixfmt nix-output-monitor nix-tree nix-fast-build
    ];
  };
}
