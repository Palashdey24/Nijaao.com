import 'package:intl/intl.dart';

class CurrencyFormatter {
  static String format(num amount) {
    final formatter = NumberFormat.currency(
      symbol: '৳ ',
      decimalDigits: 0,
      locale: 'bn_BD',
    );
    return formatter.format(amount);
  }

  static String formatWithSymbol(num amount) {
    return '৳${amount.toStringAsFixed(amount.truncateToDouble() == amount ? 0 : 2)}';
  }
}
