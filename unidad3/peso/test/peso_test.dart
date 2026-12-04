import 'package:flutter_test/flutter_test.dart';
import 'package:peso/domain/peso.dart';

void main() {
  group('calcularPeso', () {
    test('multiplica la masa por la gravedad', () {
      expect(calcularPeso(masaKg: 10, gravedad: 9.81), closeTo(98.1, 0.000001));
    });

    test('rechaza una masa que no sea mayor que cero', () {
      expect(
        () => calcularPeso(masaKg: 0, gravedad: 9.81),
        throwsArgumentError,
      );
    });

    test('rechaza una gravedad que no sea mayor que cero', () {
      expect(() => calcularPeso(masaKg: 10, gravedad: 0), throwsArgumentError);
    });
  });

  group('RegistroPeso', () {
    test('se convierte a JSON y se recupera sin perder datos', () {
      const original = RegistroPeso(
        masaKg: 60,
        gravedad: 3.71,
        pesoNewtons: 222.6,
      );

      final copia = RegistroPeso.fromJson(original.toJson());

      expect(copia.masaKg, original.masaKg);
      expect(copia.gravedad, original.gravedad);
      expect(copia.pesoNewtons, original.pesoNewtons);
    });
  });
}
