import 'package:flutter_test/flutter_test.dart';
import 'package:los_cuatro_retos/core/formatters.dart';

void main() {
  group('formatUsd', () {
    test('agrupa miles y conserva dos decimales', () {
      expect(formatUsd(1234567.5), r'$1,234,567.50');
      expect(formatUsd(68855, decimals: 0), r'$68,855');
    });

    test('maneja números negativos', () {
      expect(formatUsd(-4.24), r'-$4.24');
    });
  });

  group('parseUsdAmount', () {
    test('acepta enteros y formatos con separadores', () {
      expect(parseUsdAmount('100'), 100);
      expect(parseUsdAmount(r'$1,234.56'), 1234.56);
      expect(parseUsdAmount('12,5'), 12.5);
    });

    test('rechaza montos vacíos, inválidos o en cero', () {
      expect(parseUsdAmount(''), isNull);
      expect(parseUsdAmount('abc'), isNull);
      expect(parseUsdAmount('0'), isNull);
      expect(parseUsdAmount('-10'), isNull);
    });
  });

  group('formatFraction', () {
    test('ajusta los decimales según el tamaño de la fracción', () {
      expect(formatFraction(1.234567), '1.2346');
      expect(formatFraction(0.123456), '0.123456');
      expect(formatFraction(0.00001234), '0.00001234');
      expect(formatFraction(1234.5), '1,234.50');
    });
  });

  test('formatCryptoPrice usa decimales razonables', () {
    expect(formatCryptoPrice(68855), r'$68,855');
    expect(formatCryptoPrice(1938.97), r'$1,938.97');
    expect(formatCryptoPrice(0.5), r'$0.5000');
  });
}
