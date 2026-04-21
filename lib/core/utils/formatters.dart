import 'package:intl/intl.dart';

class AppFormatters {
  static String formatCurrency(double amount) {
    final NumberFormat formatter = NumberFormat.currency(symbol: 'Tsh');
    return formatter.format(amount);
  }

  static String formatNumber(int number) {
    final NumberFormat formatter = NumberFormat.decimalPattern();
    return formatter.format(number);
  }

  static String formatPercentage(double value) {
    final NumberFormat formatter = NumberFormat.percentPattern();
    return formatter.format(value);
  }
}
