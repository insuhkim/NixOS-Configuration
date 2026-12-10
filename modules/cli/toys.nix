{
  flake.nixosModules.cli-toys = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # fortune cowsay lolcat figlet toilet nms smassh asciiquarium cbonsai cmatrix nyancat hollywood pipes
      # sl aalib libcaca oneko
      cava mpv blanket lowfi yt-dlp # kew rmpc
    ];
  };
}
