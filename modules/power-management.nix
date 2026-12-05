{
  den.aspects.power-management = {
    # Hibernation wiring: the resume offset comes from the swapfile and the
    # resume device is the LUKS mapper, so both are read from the host here
    # rather than from the swap and luks aspects.
    nixos =
      { host, pkgs, ... }:
      {
        boot.kernelParams = [ "resume_offset=${toString host.swap.resumeOffset}" ];
        boot.resumeDevice = "/dev/mapper/${builtins.head host.luks.devices}";

        environment.systemPackages = [ pkgs.brightnessctl ];

        powerManagement.enable = true;
        services.tlp = {
          enable = true;
          pd.enable = true;
          settings = {
            PCIE_ASPM_ON_BAT = "powersupersave";
            PLATFORM_PROFILE_ON_BAT = "low-power";
            RUNTIME_PM_ON_AC = "auto";
          };
        };
        services.power-profiles-daemon.enable = false; # conflicts with TLP
        systemd.sleep.settings.Sleep = {
          AllowHibernation = "yes";
          HibernateMode = "platform shutdown";
          HibernateDelaySec = "30m";
        };
        services.logind.settings.Login = {
          HandleLidSwitch = "suspend-then-hibernate";
          HandleLidSwitchExternalPower = "ignore";
          HandlePowerKey = "ignore";
          HandlePowerKeyLongPress = "poweroff";
        };
      };
  };
}
