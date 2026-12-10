{
  flake.nixosModules.cli-util = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      antigravity-cli github-copilot-cli
      tuxedo scc peaclock wiper
    ];
  };
}
