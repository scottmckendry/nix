{ ... }:
{
  den.aspects.syncthing = {
    nixos =
      { config, host, ... }:
      let
        user = host.primaryUser;
      in
      {
        services.syncthing = {
          enable = true;
          user = user;
          group = "users";
          dataDir = "${config.users.users.${user}.home}/Documents/syncthing";
        };
      };
  };
}
