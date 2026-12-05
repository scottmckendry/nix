{ den, ... }:
{
  den.aspects.networking = {
    includes = [ den.batteries.hostname ];
    nixos =
      { host, ... }:
      {
        environment.sessionVariables.HOSTNAME = host.hostName;

        networking.networkmanager.enable = true;

        hardware.bluetooth.enable = true;
        hardware.bluetooth.powerOnBoot = true;
      };
  };
}
