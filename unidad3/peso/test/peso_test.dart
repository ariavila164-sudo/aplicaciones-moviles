import 'package:flutter_test/flutter_test.dart';
import 'package:peso/domain/peso.dart';

void main() {
  group('calcularPeso', () {
    test('multiplica la masa por la gravedad', () {
      expect(
        calcularPeso(masaKg: 10, gravedad: gravedadTierra),
        closeTo(98.1, 0.000001),
      );
      expect(
        calcularPeso(masaKg: 10, gravedad: gravedadLuna),
        closeTo(16.2, 0.000001),
      );
    });

    test('rechaza una masa que no sea mayor que cero', () {
      expect(
        () => calcularPeso(masaKg: 0, gravedad: gravedadTierra),
        throwsArgumentError,
      );
    });

    test('rechaza una gravedad que no sea mayor que cero', () {
      expect(() => calcularPeso(masaKg: 10, gravedad: 0), throwsArgumentError);
    });
  });

  group('RegistroPeso', () {
    test('se convierte a JSON y se recupera sin perder datos', () {
      final original = RegistroPeso(
        nombre: 'Ana',
        masaKg: 60,
        gravedad: gravedadMarte,
        pesoNewtons: 222.6,
        fecha: DateTime(2026, 12, 3, 10, 30),
      );

      final copia = RegistroPeso.fromJson(original.toJson());

      expect(copia.nombre, original.nombre);
      expect(copia.masaKg, original.masaKg);
      expect(copia.gravedad, original.gravedad);
      expect(copia.pesoNewtons, original.pesoNewtons);
      expect(copia.fecha, original.fecha);
    });
  });
}
