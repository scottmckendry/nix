{ den, ... }:
{
  den.aspects.core.includes = with den.aspects; [
    boot
    security
    swap
    luks
    flakemill
    nix-settings
    locale
    fonts
    hjem
  ];
}
