_: {
  flake.nixosModules.dadbox-configuration =
    { inputs, pkgs, config, ... }:
    let
      nvidiaPkg = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    in
    {
      imports = [
        ./_hardware-configuration.nix
        inputs.disko.nixosModules.disko
        ./_disko.nix
      ];

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      services.xserver.videoDrivers = [ "nvidia" ];

      hardware.nvidia = {
        open = false;
        modesetting.enable = true;
        powerManagement.enable = true;
        powerManagement.finegrained = true;
        nvidiaSettings = true;
        package = nvidiaPkg;
      };

      boot.extraModulePackages = [ nvidiaPkg ];

      # This value determines the NixOS release from which the default
      # settings for stateful data, like file locations and database versions
      # on your system were taken.
      system.stateVersion = "26.11";

      networking.hostName = "dadbox"; # Define your hostname.

      environment.systemPackages = with pkgs; [ google-chrome ];
    };
}
