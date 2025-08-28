// lib/utils/num_formatters.dart
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

final NumberFormat currencyFormatter = NumberFormat.decimalPattern('id_ID');

String formatCurrency(double n) => currencyFormatter.format(n.round());

class ThousandsFormatter extends TextInputFormatter {
  // format while typing: remove non-digits and add thousand separators
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitsOnly.isEmpty) {
      return const TextEditingValue(text: '', selection: TextSelection.collapsed(offset: 0));
    }
    final intVal = int.tryParse(digitsOnly) ?? 0;
    final formatted = currencyFormatter.format(intVal);
    return TextEditingValue(text: formatted, selection: TextSelection.collapsed(offset: formatted.length));
  }
}
