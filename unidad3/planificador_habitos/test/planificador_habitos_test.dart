import 'package:flutter_test/flutter_test.dart';
import 'package:planificador_habitos/planificador_habitos.dart';

// Pruebas TDD (rojo→verde→refactor) del planificador de hábitos.
void main() {
  DateTime d(int y, int m, int dia) => DateTime(y, m, dia);

  test('se puede agregar un hábito con nombre', () {
    final p = PlanificadorHabitos()..agregar('leer', 'Leer 20 minutos');
    expect(p.contiene('leer'), isTrue);
    expect(p.nombre('leer'), 'Leer 20 minutos');
  });

  test('agregar hábito con id vacío lanza', () {
    expect(() => PlanificadorHabitos().agregar('', 'X'), throwsArgumentError);
  });

  test('agregar hábito con nombre vacío o en blanco lanza', () {
    final p = PlanificadorHabitos();
    expect(() => p.agregar('a', ''), throwsArgumentError);
    expect(() => p.agregar('a', '   '), throwsArgumentError);
  });

  test('no se puede agregar dos veces el mismo id', () {
    final p = PlanificadorHabitos()..agregar('leer', 'Leer');
    expect(() => p.agregar('leer', 'Otro'), throwsA(isA<ErrorHabito>().having((e) => e.codigo, 'codigo', 'ID_OCUPADO')));
  });

  test('hábito inexistente lanza ErrorHabito(NO_EXISTE)', () {
    final p = PlanificadorHabitos();
    expect(() => p.completar('nada', d(2026, 12, 1)), throwsA(isA<ErrorHabito>().having((e) => e.codigo, 'codigo', 'NO_EXISTE')));
    expect(() => p.racha('nada', d(2026, 12, 1)), throwsA(isA<ErrorHabito>()));
  });

  test('marcar un día como completado y consultarlo', () {
    final p = PlanificadorHabitos()..agregar('gym', 'Gimnasio');
    p.completar('gym', d(2026, 12, 1));
    expect(p.completado('gym', d(2026, 12, 1)), isTrue);
    expect(p.completado('gym', d(2026, 12, 2)), isFalse);
  });

  test('la hora del día no importa; se guarda por fecha', () {
    final p = PlanificadorHabitos()..agregar('gym', 'Gimnasio');
    p.completar('gym', DateTime(2026, 12, 1, 23, 59));
    expect(p.completado('gym', DateTime(2026, 12, 1, 1, 0)), isTrue);
  });

  test('marcar dos veces el mismo día no duplica', () {
    final p = PlanificadorHabitos()..agregar('gym', 'Gimnasio');
    p.completar('gym', d(2026, 12, 1));
    p.completar('gym', d(2026, 12, 1));
    expect(p.completados('gym').length, 1);
  });

  test('desmarcar quita el día', () {
    final p = PlanificadorHabitos()..agregar('gym', 'Gimnasio');
    p.completar('gym', d(2026, 12, 1));
    p.desmarcar('gym', d(2026, 12, 1));
    expect(p.completado('gym', d(2026, 12, 1)), isFalse);
  });

  test('racha cuenta días consecutivos hasta la fecha', () {
    final p = PlanificadorHabitos()..agregar('leer', 'Leer');
    p.completar('leer', d(2026, 12, 1));
    p.completar('leer', d(2026, 12, 2));
    p.completar('leer', d(2026, 12, 3));
    expect(p.racha('leer', d(2026, 12, 3)), 3);
  });

  test('racha se rompe por un día sin completar', () {
    final p = PlanificadorHabitos()..agregar('leer', 'Leer');
    p.completar('leer', d(2026, 12, 1));
    p.completar('leer', d(2026, 12, 3));
    expect(p.racha('leer', d(2026, 12, 3)), 1);
  });

  test('racha es 0 si la fecha no está completada', () {
    final p = PlanificadorHabitos()..agregar('leer', 'Leer');
    p.completar('leer', d(2026, 12, 1));
    expect(p.racha('leer', d(2026, 12, 2)), 0);
  });

  test('cruza el cambio de mes y año', () {
    final p = PlanificadorHabitos()..agregar('x', 'X');
    p.completar('x', d(2026, 12, 30));
    p.completar('x', d(2026, 12, 31));
    p.completar('x', d(2027, 1, 1));
    expect(p.racha('x', d(2027, 1, 1)), 3);
  });

  test('completadosEnSemana cuenta lunes a domingo', () {
    final p = PlanificadorHabitos()..agregar('x', 'X');
    // diciembre 2026: lunes 30; enero 2027 domingo 3... verifica con fechas reales
    final lunes = d(2026, 12, 7); // lunes
    expect(lunes.weekday, DateTime.monday);
    p.completar('x', lunes);
    p.completar('x', lunes.add(const Duration(days: 3))); // jueves
    p.completar('x', lunes.add(const Duration(days: 6))); // domingo
    p.completar('x', lunes.add(const Duration(days: 7))); // lunes siguiente
    expect(p.completadosEnSemana('x', lunes.add(const Duration(days: 5))), 3);
  });

  test('tasaCompletado = días completados / días del periodo', () {
    final p = PlanificadorHabitos()..agregar('x', 'X');
    p.completar('x', d(2026, 12, 1));
    p.completar('x', d(2026, 12, 2));
    p.completar('x', d(2026, 12, 3));
    expect(p.tasaCompletado('x', d(2026, 12, 1), 4), closeTo(0.75, 0.0001));
  });

  test('tasaCompletado rechaza periodos inválidos', () {
    final p = PlanificadorHabitos()..agregar('x', 'X');
    expect(() => p.tasaCompletado('x', d(2026, 12, 1), 0), throwsArgumentError);
    expect(() => p.tasaCompletado('x', d(2026, 12, 1), -3), throwsArgumentError);
  });

  test('quitar un hábito borra sus marcas', () {
    final p = PlanificadorHabitos()..agregar('x', 'X');
    p.completar('x', d(2026, 12, 1));
    p.quitar('x');
    expect(p.contiene('x'), isFalse);
    expect(() => p.completado('x', d(2026, 12, 1)), throwsA(isA<ErrorHabito>()));
  });
}
