import 'package:intl/intl.dart';

class DateFormatter {
  static String format(String date) {
    if (date.trim().isEmpty) return '';

    try {
      final parsedDate = DateTime.parse(date.trim());
      return DateFormat('yyyy-MM-dd').format(parsedDate);
    } catch (e) {
      return '';
    }
  }
}
