{
  flake.nixOnDroidModules.droid =
    { pkgs, ... }:
    {
      environment.motd = "Hello, world!";

      environment.packages = with pkgs; [
        procps killall diffutils findutils utillinux tzdata hostname
        man which gawk gnugrep gnupg gnused gnutar bzip2 gzip xz zip unzip
        curl wget less jq tree file coreutils

        blesh zellij fzf zoxide eza bat yazi fd
        ripgrep tealdeer dust btop fastfetch ouch

        neovim git jujutsu delta openssh
      ];

      environment.etcBackupExtension = ".bak";

      system.stateVersion = "24.05";

      nix.extraOptions = ''
        experimental-features = nix-command flakes
      '';

      time.timeZone = "Asia/Seoul";

      home-manager = {
        config = ./_home;
        backupFileExtension = "hm-bak";
        useGlobalPkgs = true;
      };

      nix.package = pkgs.lixPackageSets.stable.lix;
    };
}
