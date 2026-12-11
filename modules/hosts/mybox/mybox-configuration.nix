_: {
  flake.nixosModules.mybox-configuration =
    { inputs, pkgs,  ... }:
    {
      imports = [
        ./_hardware-configuration.nix
        inputs.disko.nixosModules.disko
        ./_disko.nix
      ];

      # This value determines the NixOS release from which the default
      # settings for stateful data, like file locations and database versions
      # on your system were taken.
      system.stateVersion = "26.11";

      networking.hostName = "mybox"; # Define your hostname.

      zramSwap.enable = true;

      nix.nixPath = [ "nixpkgs=${inputs.nixpkgs.outPath}" ];

      environment.systemPackages = [ pkgs.hdparm ];
      services.udev.extraRules = ''
        ACTION=="add|change", KERNEL=="sd[a-z]", ENV{ID_SERIAL_SHORT}=="88PX500AS", RUN+="${pkgs.hdparm}/bin/hdparm -S 120 /dev/%k"
      '';

    };
}
