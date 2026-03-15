import 'package:intl/intl.dart';

class CopFormatter {
  CopFormatter._();
  static String formatPrice(String? numberString) {
    try {
      if (numberString == null || numberString.isEmpty) return '';

      double number = double.parse(numberString.trim());
      number = double.parse(number.toStringAsFixed(2));

      final format = NumberFormat('#,##0.00', 'es_CO');
      final String formatted = format.format(number);

      return '\$$formatted';
    } catch (e) {
      return 'Error';
    }
  }
}
