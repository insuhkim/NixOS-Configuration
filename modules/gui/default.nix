{ self, ... }: {
  flake.nixosModules.gui = { pkgs, ... }:
    {
      imports = with self.nixosModules; [
        kitty
        zen-browser
        wine
        spotify
        gaming
      ];

      environment.systemPackages = with pkgs; [
        webcord
        ferdium
        readest
        obsidian
        zed-editor
        vscode
        zathura
        imv
      ];

      programs.localsend = {
        enable = true;
        openFirewall = true;
      };
    };
}
