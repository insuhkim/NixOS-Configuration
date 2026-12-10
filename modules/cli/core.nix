{ self, ... }: {
  flake.nixosModules.cli-core = { pkgs, inputs, ... }: {
    imports = with self.nixosModules; [
      bash
      git
      jujutsu
      starship
      yazi
      inputs.nix-index-database.nixosModules.default
    ];
    programs.nix-index-database.comma.enable = true;

    programs.zoxide.enable = true;
    programs.bat.enable = true;
    programs.lazygit.enable = true;

    environment.systemPackages = with pkgs; [
      neovim
      dust btop delta eza fastfetch fd fzf gh ripgrep tealdeer zellij
      nixd nixfmt nix-output-monitor nh nix-tree nix-fast-build devenv
      antigravity-cli github-copilot-cli
      tuxedo scc peaclock wiper
    ];
  };
}
