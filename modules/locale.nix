{ vars, ... }:
{
  time.timeZone = vars.timezone;

  i18n.defaultLocale = vars.locale;
}
