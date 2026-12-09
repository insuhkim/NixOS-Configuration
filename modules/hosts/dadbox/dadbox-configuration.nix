_: {
  flake.nixosModules.dadbox-configuration = { inputs, pkgs, ... }: {
    imports = [
      ./_hardware-configuration.nix
      inputs.disko.nixosModules.disko
      ./_disko.nix
    ];

    hardware.graphics.enable = true;
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia = {
      modesetting.enable = true;
    };

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken.
    system.stateVersion = "26.11";

    networking.hostName = "dadbox"; # Define your hostname.

    environment.systemPackages = with pkgs; [ google-chrome ];
  };
}
