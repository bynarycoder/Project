import 'package:intl/intl.dart';

/// Store money as integer kobo; convert only at the display boundary.
String formatNaira(int kobo) => NumberFormat.currency(locale: 'en_NG', symbol: '₦', decimalDigits: 2).format(kobo / 100);
String formatNgnNumber(int kobo) => NumberFormat('#,##0.00', 'en_NG').format(kobo / 100);

/// Reject scientific notation, negative values and more than two decimal places.
int? parseNairaToKobo(String raw) {
  final value = raw.trim().replaceAll(',', '');
  if (!RegExp(r'^\d{1,9}(?:\.\d{1,2})?$').hasMatch(value)) return null;
  final parts = value.split('.');
  final whole = int.tryParse(parts[0]);
  if (whole == null) return null;
  final fraction = parts.length == 2 ? parts[1].padRight(2, '0') : '00';
  return whole * 100 + int.parse(fraction);
}
