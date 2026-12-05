{
  den.aspects.swap.nixos =
    { host, ... }:
    {
      swapDevices = [
        {
          device = "/swapfile";
          size = host.swap.size;
        }
      ];
    };
}
