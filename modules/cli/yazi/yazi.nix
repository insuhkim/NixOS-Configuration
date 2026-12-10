_: {
  flake.nixosModules.yazi = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      ffmpeg
      jq
      poppler
      fd
      ripgrep
      fzf
      zoxide
      resvg
      imagemagick
      ouch
      # nushell # for sudo
      # mediainfo
    ];
    programs.yazi = {
      enable = true;
      plugins = with pkgs.yaziPlugins; {
        inherit
          smart-enter
          git
          full-border
          toggle-pane
          smart-filter
          # diff
          # mediainfo
          ouch
          piper
          sudo
          starship
          ;
      };
      initLua = ./init.lua;
      settings.yazi = {
        plugin.prepend_fetchers = [
          {
            url = "*";
            run = "git";
            group = "git";
          }
          {
            url = "*/";
            run = "git";
            group = "git";
          }
        ];
      };
      settings.keymap = {
        mgr.prepend_keymap = [
          {
            on = [ "C" ];
            run = "plugin ouch";
            desc = "Compress with ouch";
          }
          {
            on = [ "l" ];
            run = "plugin smart-enter";
            desc = "Enter directory or open file";
          }
          {
            on = [ "f" ];
            run = "plugin smart-filter";
            desc = "Smart filter";
          }
          {
            on = [ "T" ];
            run = "plugin toggle-pane min-preview";
            desc = "Maximize preview";
          }

          # sudo cp/mv
          {
            on = [ "R" "p" "p" ];
            run = "plugin sudo -- paste";
            desc = "sudo paste";
          }

          # sudo cp/mv --force
          {
            on = [ "R" "P" ];
            run = "plugin sudo -- paste --force";
            desc = "sudo paste";
          }

          # sudo mv
          {
            on = [ "R" "r" ];
            run = "plugin sudo -- rename";
            desc = "sudo rename/bulk-rename";
          }

          # sudo ln -s (absolute-path)
          {
            on = [ "R" "p" "l" ];
            run = "plugin sudo -- link";
            desc = "sudo link";
          }

          # sudo ln -s (relative-path)
          {
            on = [ "R" "p" "r" ];
            run = "plugin sudo -- link --relative";
            desc = "sudo link relative path";
          }

          # sudo ln
          {
            on = [ "R" "p" "L" ];
            run = "plugin sudo -- hardlink";
            desc = "sudo hardlink";
          }

          # sudo touch/mkdir
          {
            on = [ "R" "a" ];
            run = "plugin sudo -- create";
            desc = "sudo create";
          }

          # sudo trash
          {
            on = [ "R" "d" ];
            run = "plugin sudo -- remove";
            desc = "sudo trash";
          }

          # sudo delete
          {
            on = [ "R" "D" ];
            run = "plugin sudo -- remove --permanently";
            desc = "sudo delete";
          }

          # sudo chmod
          {
            on = [ "R" "m" ];
            run = "plugin sudo -- chmod";
            desc = "sudo chmod";
          }
        ];
      };
    };
  };
}
