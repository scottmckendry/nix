{
  den.aspects.locale.nixos =
    { host, ... }:
    {
      services.automatic-timezoned.enable = host.locale.automaticTimezone;

      i18n = {
        defaultLocale = host.locale.default;
        supportedLocales = host.locale.supported;
      };
    };
}
