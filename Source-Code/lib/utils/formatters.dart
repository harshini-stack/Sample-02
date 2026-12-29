import '../models/app_preferences.dart';

/// Formatting helpers for distances, currency, and dates.
class Formatters {
  static String formatOdometer(int value, DistanceUnit unit) {
    final formatted = _addThousandsSeparator(value);
    return '$formatted ${unit.label}';
  }

  static String formatCurrency(double amount) {
    return '\$${amount.toStringAsFixed(2)}';
  }

  static String formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  static String _addThousandsSeparator(int number) {
    final str = number.abs().toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      final reverseIndex = str.length - i;
      if (i > 0 && reverseIndex % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(str[i]);
    }
    return number < 0 ? '-${buffer.toString()}' : buffer.toString();
  }
}
