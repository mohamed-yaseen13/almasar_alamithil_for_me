import '../../features/language/presentation/provider/language_provider.dart';

class ArabicPeriodFormatter {
  /// type: 'day' or 'month', duration: the count
  static String format(String type, int duration) {
    final form = duration == 1
        ? 'singular'
        : duration == 2
        ? 'dual'
        : 'plural';

    final word = LanguageProvider.translate('rent_periods', '${type}_$form');

    // singular/dual already read naturally in Arabic without the number
    if (duration <= 2) return word;

    // 3+ : show the number alongside the plural word, e.g. "3 أيام"
    return '$duration $word';
  }
}
