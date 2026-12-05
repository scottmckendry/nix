{
  den.aspects.luks.nixos =
    { host, pkgs, ... }:
    {
      boot.initrd.luks.devices = builtins.listToAttrs (
        map (deviceName: {
          name = deviceName;
          value.crypttabExtraOpts = [
            "tpm2-device=auto"
            "headless=yes"
            "timeout=10s"
          ];
        }) host.luks.devices
      );

      environment.systemPackages = with pkgs; [
        tpm2-tss
        tpm2-tools
      ];
    };
}
