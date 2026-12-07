import 'package:flutter_test/flutter_test.dart';
import 'package:tenis_puntaje/puntaje_tenis.dart';

// Pruebas TDD (rojo→verde→refactor) de la puntuación clásica de un juego de tenis.
void main() {
  test('el juego empieza en 0-0', () {
    expect(PuntajeTenis().puntaje, '0-0');
  });

  test('el primer punto da 15-0', () {
    final p = PuntajeTenis()..punto(1);
    expect(p.puntaje, '15-0');
  });

  test('dos puntos da 30-0', () {
    final p = PuntajeTenis()
      ..punto(1)
      ..punto(1);
    expect(p.puntaje, '30-0');
  });

  test('tres puntos da 40-0', () {
    final p = PuntajeTenis()
      ..punto(1)
      ..punto(1)
      ..punto(1);
    expect(p.puntaje, '40-0');
  });

  test('empates se llaman 15-15, 30-30', () {
    final p = PuntajeTenis();
    p.punto(1); p.punto(2);
    expect(p.puntaje, '15-15');
    p.punto(1); p.punto(2);
    expect(p.puntaje, '30-30');
  });

  test('40-40 es Deuce', () {
    final p = PuntajeTenis();
    for (var i = 0; i < 3; i++) { p.punto(1); p.punto(2); }
    expect(p.puntaje, 'Deuce');
  });

  test('ventaja para el jugador 1 tras un punto en Deuce', () {
    final p = PuntajeTenis(nombreJ1: 'Ana');
    for (var i = 0; i < 3; i++) { p.punto(1); p.punto(2); }
    p.punto(1);
    expect(p.puntaje, 'Ventaja Ana');
  });

  test('ventaja para el jugador 2 y regreso a Deuce si el rival empata', () {
    final p = PuntajeTenis(nombreJ2: 'Beto');
    for (var i = 0; i < 3; i++) { p.punto(1); p.punto(2); }
    p.punto(2);
    expect(p.puntaje, 'Ventaja Beto');
    p.punto(1);
    expect(p.puntaje, 'Deuce');
  });

  test('en Deuce no se gana con un punto; hace falta dos de ventaja', () {
    final p = PuntajeTenis();
    for (var i = 0; i < 3; i++) { p.punto(1); p.punto(2); }
    p.punto(1);
    expect(p.ganadorUltimoPunto, isNull);
    p.punto(1);
    expect(p.ganadorUltimoPunto, 1);
  });

  test('se gana con margen de dos desde 40-30', () {
    final p = PuntajeTenis();
    p.punto(1); p.punto(1); p.punto(1); // 40-0
    p.punto(2); p.punto(2); // 40-30
    final ganador = p.punto(1); // 40-30 + punto = juego
    expect(ganador, 1);
  });

  test('no se gana con 40-30 si el rival anota (va a Deuce)', () {
    final p = PuntajeTenis();
    p.punto(1); p.punto(1); p.punto(1);
    p.punto(2); p.punto(2);
    expect(p.punto(2), isNull);
    expect(p.puntaje, 'Deuce');
  });

  test('tras ganar un juego se reinicia el puntaje', () {
    final p = PuntajeTenis()
      ..punto(1)
      ..punto(1)
      ..punto(1)
      ..punto(1);
    expect(p.puntaje, '0-0');
  });

  test('se gana con 40-15 + punto (margen dos desde tres puntos a uno)', () {
    final p = PuntajeTenis();
    p.punto(1); p.punto(1); p.punto(1); // 40-0
    p.punto(2); // 40-15
    expect(p.punto(1), 1);
  });

  test('cada punto válido alterna quién marcó', () {
    final p = PuntajeTenis();
    p.punto(2);
    expect(p.puntaje, '0-15');
    p.punto(1);
    expect(p.puntaje, '15-15');
  });

  test('jugador inválido lanza ArgumentError', () {
    final p = PuntajeTenis();
    expect(() => p.punto(3), throwsArgumentError);
    expect(() => p.punto(0), throwsArgumentError);
  });

  test('juegos ganados se cuentan por jugador', () {
    final p = PuntajeTenis();
    for (var i = 0; i < 4; i++) { p.punto(1); }
    expect(p.juegosGanadosJ1, 1);
    expect(p.juegosGanadosJ2, 0);
  });
}
