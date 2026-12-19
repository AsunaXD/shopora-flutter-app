/// Formatting helpers shared across the app.
class AppFormatters {
  AppFormatters._();

  /// Formats a numeric amount as a USD price string (e.g. `109.95` -> `$109.95`).
  static String formatCurrency(double amount, {bool showNegative = false}) {
    final abs = amount.abs().toStringAsFixed(2);
    if (showNegative && amount > 0) return '-\$$abs';
    if (amount < 0) return '-\$$abs';
    return '\$$abs';
  }
}
