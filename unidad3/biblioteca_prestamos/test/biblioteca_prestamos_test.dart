import 'package:flutter_test/flutter_test.dart';
import 'package:biblioteca_prestamos/biblioteca_prestamos.dart';

// Pruebas TDD (rojo→verde→refactor) de la biblioteca con préstamos y multas.
void main() {
  DateTime d(int y, int m, int dia) => DateTime(y, m, dia);

  Biblioteca conLibro() {
    final b = Biblioteca();
    b.registrarLibro(id: 'b1', titulo: 'Rayuela', autor: 'Cortázar');
    return b;
  }

  test('registrar un libro y listarlo', () {
    final b = conLibro();
    expect(b.tituloDe('b1'), 'Rayuela');
    expect(b.libros.length, 1);
  });

  test('id, título y autor obligatorios (no vacíos)', () {
    final b = Biblioteca();
    expect(() => b.registrarLibro(id: '', titulo: 'X', autor: 'Y'), throwsArgumentError);
    expect(() => b.registrarLibro(id: 'a', titulo: ' ', autor: 'Y'), throwsArgumentError);
    expect(() => b.registrarLibro(id: 'a', titulo: 'X', autor: ''), throwsArgumentError);
  });

  test('no se puede registrar dos veces el mismo id', () {
    final b = conLibro();
    expect(
      () => b.registrarLibro(id: 'b1', titulo: 'Otro', autor: 'X'),
      throwsA(isA<ErrorBiblioteca>().having((e) => e.codigo, 'codigo', 'ID_OCUPADO')),
    );
  });

  test('libro inexistente lanza NO_EXISTE', () {
    final b = Biblioteca();
    expect(() => b.prestar(id: 'nada', usuario: 'Ana', fecha: d(2026, 12, 1)), throwsA(isA<ErrorBiblioteca>().having((e) => e.codigo, 'codigo', 'NO_EXISTE')));
    expect(() => b.disponible('nada'), throwsA(isA<ErrorBiblioteca>()));
  });

  test('un libro disponible se puede prestar deja de estar disponible', () {
    final b = conLibro();
    expect(b.disponible('b1'), isTrue);
    b.prestar(id: 'b1', usuario: 'Ana', fecha: d(2026, 12, 1));
    expect(b.disponible('b1'), isFalse);
  });

  test('no se puede prestar dos veces el mismo libro', () {
    final b = conLibro();
    b.prestar(id: 'b1', usuario: 'Ana', fecha: d(2026, 12, 1));
    expect(
      () => b.prestar(id: 'b1', usuario: 'Beto', fecha: d(2026, 12, 2)),
      throwsA(isA<ErrorBiblioteca>().having((e) => e.codigo, 'codigo', 'YA_PRESTADO')),
    );
  });

  test('usuario obligatorio (no vacío)', () {
    final b = conLibro();
    expect(() => b.prestar(id: 'b1', usuario: '   ', fecha: d(2026, 12, 1)), throwsArgumentError);
  });

  test('plazo por defecto: 14 días; vencimiento = prestamo + 14', () {
    final b = conLibro();
    final p = b.prestar(id: 'b1', usuario: 'Ana', fecha: d(2026, 12, 1));
    expect(Biblioteca.diasPrestamo, 14);
    expect(p.fechaVencimiento, d(2026, 12, 15));
  });

  test('devolver antes del vencimiento: sin retraso ni multa', () {
    final b = conLibro();
    b.prestar(id: 'b1', usuario: 'Ana', fecha: d(2026, 12, 1));
    final r = b.devolver(id: 'b1', fecha: d(2026, 12, 10));
    expect(r.diasRetraso, 0);
    expect(r.multa, 0);
    expect(b.disponible('b1'), isTrue);
  });

  test('devolver exactamente en el vencimiento: sin retraso', () {
    final b = conLibro();
    b.prestar(id: 'b1', usuario: 'Ana', fecha: d(2026, 12, 1));
    final r = b.devolver(id: 'b1', fecha: d(2026, 12, 15));
    expect(r.diasRetraso, 0);
    expect(r.multa, 0);
  });

 
}
