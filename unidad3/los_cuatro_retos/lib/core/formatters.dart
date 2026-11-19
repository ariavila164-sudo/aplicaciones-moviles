/// Utilidades de formato para no depender de paquetes adicionales.
library;

const _weekdays = ['lun', 'mar', 'mié', 'jue', 'vie', 'sáb', 'dom'];
const _months = [
  'ene',
  'feb',
  'mar',
  'abr',
  'may',
  'jun',
  'jul',
  'ago',
  'sep',
  'oct',
  'nov',
  'dic',
];

String twoDigits(int value) => value.toString().padLeft(2, '0');

String _groupDigits(String digits) {
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

String formatUsd(num value, {int decimals = 2}) {
  final sign = value < 0 ? '-' : '';
  final fixed = value.abs().toStringAsFixed(decimals);
  final parts = fixed.split('.');
  final grouped = _groupDigits(parts.first);
  final fraction = parts.length > 1 ? '.${parts.last}' : '';
  return '$sign\$$grouped$fraction';
}

String formatCryptoPrice(double value) {
  if (value >= 10000) return formatUsd(value, decimals: 0);
  if (value >= 1) return formatUsd(value, decimals: 2);
  return formatUsd(value, decimals: 4);
}

String formatFraction(double value) {
  if (!value.isFinite) return '—';
  if (value >= 1000) {
    final parts = value.toStringAsFixed(2).split('.');
    return '${_groupDigits(parts.first)}.${parts.last}';
  }
  if (value >= 1) return value.toStringAsFixed(4);
  if (value >= 0.01) return value.toStringAsFixed(6);
  return value.toStringAsFixed(8);
}

String formatPercent(double value) {
  final sign = value >= 0 ? '+' : '';
  return '$sign${value.toStringAsFixed(2)}%';
}

/// Acepta montos como `100`, `1,000.50` o `12,5`.
double? parseUsdAmount(String raw) {
  final trimmed = raw.trim();
  if (trimmed.contains('-')) return null;
  var value = trimmed.replaceAll(RegExp(r'[^0-9.,]'), '');
  if (value.isEmpty) return null;

  if (value.contains(',') && value.contains('.')) {
    // Formato 1,234.56 (coma para miles, punto decimal).
    value = value.replaceAll(',', '');
  } else if (value.contains(',')) {
    // Formato 1234,56 (coma decimal).
    value = value.replaceAll(',', '.');
  }

  final amount = double.tryParse(value);
  if (amount == null || !amount.isFinite || amount <= 0) return null;
  return amount;
}

String shortDate(DateTime date) {
  return '${twoDigits(date.day)} ${_months[date.month - 1]} ${date.year}';
}

String shortDateNoYear(DateTime date) {
  return '${twoDigits(date.day)} ${_months[date.month - 1]}';
}

String weekdayShort(DateTime date) => _weekdays[date.weekday - 1];

String hourMinute(DateTime date) => '${twoDigits(date.hour)}:${twoDigits(date.minute)}';

String hourLabel(DateTime date) => '${twoDigits(date.hour)}:00';

String relativeTime(DateTime time, {DateTime? now}) {
  final current = now ?? DateTime.now();
  final diff = current.difference(time);
  if (diff.inSeconds < 45) return 'hace un momento';
  if (diff.inMinutes < 60) return 'hace ${diff.inMinutes} min';
  if (diff.inHours < 24) return 'hace ${diff.inHours} h';
  return 'hace ${diff.inDays} d';
}
