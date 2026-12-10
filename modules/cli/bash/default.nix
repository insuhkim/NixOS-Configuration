_: {
  flake.nixosModules.bash = _: {
    programs.bash = {
      enable = true;
      shellAliases = {
        zed = "zeditor";
        ls = "eza --icons=always";
        lt = "eza --icons=always --tree --level=2";
        ff = "fastfetch";
      };

      blesh.enable = true;
      interactiveShellInit = ''
        source ${./.blerc}
      '';
    };
  };
}
