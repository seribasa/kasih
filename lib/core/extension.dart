import 'package:intl/intl.dart';

extension StringExtension on String {
  String capitalize() {
    if (isEmpty || length == 1) return toUpperCase();
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }

  bool get isNullOrEmpty {
    return isEmpty;
  }

  bool get isNotNullOrEmpty {
    return isNotEmpty;
  }
}

const String emptyString = '';

extension DateTimeExtension on DateTime? {
  /// default format is dd-MM-yyyy
  String formattedDate({String? format}) {
    if (this == null) return emptyString;
    return format != null
        ? DateFormat(format).format(this!)
        : DateFormat('dd-MM-yyyy').format(this!);
  }
}
