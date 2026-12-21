import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

/// Overrides [MaterialLocalizations.timeOfDayFormat] to always use 12-hour
/// format (`h:mm a`) for locales whose default Material format is 24-hour.
///
/// `en` and `ar` already return [TimeOfDayFormat.h_colon_mm_space_a] when
/// `MediaQueryData.alwaysUse24HourFormat` is `false`, whereas `tr` defaults
/// to [TimeOfDayFormat.HH_colon_mm] regardless of that flag.
class Force12HourDelegate extends LocalizationsDelegate<MaterialLocalizations> {
  const Force12HourDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'tr';

  @override
  Future<MaterialLocalizations> load(Locale locale) async {
    final String localeName = intl.Intl.canonicalizedLocale(locale.toString());
    final String dateLocale = intl.DateFormat.localeExists(localeName)
        ? localeName
        : locale.languageCode;
    final String numberLocale = intl.NumberFormat.localeExists(localeName)
        ? localeName
        : locale.languageCode;

    return _Tr12HourLocalizations(
      localeName: localeName,
      fullYearFormat: intl.DateFormat.y(dateLocale),
      compactDateFormat: intl.DateFormat.yMd(dateLocale),
      shortDateFormat: intl.DateFormat.yMMMd(dateLocale),
      mediumDateFormat: intl.DateFormat.MMMEd(dateLocale),
      longDateFormat: intl.DateFormat.yMMMMEEEEd(dateLocale),
      yearMonthFormat: intl.DateFormat.yMMMM(dateLocale),
      shortMonthDayFormat: intl.DateFormat.MMMd(dateLocale),
      decimalFormat: intl.NumberFormat.decimalPattern(numberLocale),
      twoDigitZeroPaddedFormat: intl.NumberFormat('00', numberLocale),
    );
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<MaterialLocalizations> old) =>
      false;
}

class _Tr12HourLocalizations extends MaterialLocalizationTr {
  const _Tr12HourLocalizations({
    super.localeName = 'tr',
    required super.fullYearFormat,
    required super.compactDateFormat,
    required super.shortDateFormat,
    required super.mediumDateFormat,
    required super.longDateFormat,
    required super.yearMonthFormat,
    required super.shortMonthDayFormat,
    required super.decimalFormat,
    required super.twoDigitZeroPaddedFormat,
  });

  @override
  TimeOfDayFormat get timeOfDayFormatRaw => TimeOfDayFormat.h_colon_mm_space_a;

  @override
  TimeOfDayFormat timeOfDayFormat({
    bool alwaysUse24HourFormat = false,
  }) =>
      TimeOfDayFormat.h_colon_mm_space_a;
}
