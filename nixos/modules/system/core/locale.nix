{
  config,
  lib,
  ...
}: {
  time.timeZone = config.system.timezone;

  i18n = {
    defaultLocale = config.system.locale;
    extraLocaleSettings = lib.genAttrs [
      "LC_ADDRESS"
      "LC_IDENTIFICATION"
      "LC_MEASUREMENT"
      "LC_MONETARY"
      "LC_NAME"
      "LC_NUMERIC"
      "LC_PAPER"
      "LC_TELEPHONE"
      "LC_TIME"
    ] (_: config.system.locale);
  };
}
