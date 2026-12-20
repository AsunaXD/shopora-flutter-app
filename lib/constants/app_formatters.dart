/// Formatting helpers shared across the app.
class AppFormatters {
  AppFormatters._();

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// Formats a numeric amount as a USD price string (e.g. `109.95` -> `$109.95`).
  static String formatCurrency(double amount, {bool showNegative = false}) {
    final abs = amount.abs().toStringAsFixed(2);
    if (showNegative && amount > 0) return '-\$$abs';
    if (amount < 0) return '-\$$abs';
    return '\$$abs';
  }

  /// Formats a [DateTime] as `d MMM yyyy` (e.g. `20 Dec 2026`).
  static String formatDate(DateTime date) {
    return '${date.day} ${_months[date.month - 1]} ${date.year}';
  }
}
