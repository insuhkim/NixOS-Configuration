{
  flake.nixosModules.user =
    { lib, config, ... }:
    {
      options.my = {
        username = lib.mkOption {
          type = lib.types.str;
          default = "insuhkim";
          description = "Primary user name shared across NixOS";
        };
        email = lib.mkOption {
          type = lib.types.str;
          default = "insuhkim@naver.com";
          description = "Primary email";
        };
      };
      config = {
        # Define a user account. Don't forget to set a password with ‘passwd’.
        users.users.${config.my.username} = {
          isNormalUser = true;
          description = config.my.username;
          initialPassword = "password";
          extraGroups = [
            "networkmanager"
            "wheel"
          ];
          packages = [ ];
        };
      };
    };
}
