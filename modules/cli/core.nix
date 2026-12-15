{ self, ... }: {
  flake.nixosModules.cli-core = { pkgs, ... }: {
    imports = with self.nixosModules; [
      bash
      git
      jujutsu
      starship
      yazi
      nixtools
    ];

    programs.zoxide.enable = true;
    programs.bat.enable = true;
    programs.lazygit.enable = true;
    programs.neovim.enable = true;

    environment.systemPackages = with pkgs; [
      dust btop delta eza fastfetch fd fzf gh ripgrep tealdeer zellij ouch
    ];
  };
}
