/// Puntuación clásica de un **juego** de tenis (no partido/set).
///
/// Puntos por jugador: 0 → 15 → 30 → 40; en 40-40 ("Deuce") hace falta una
/// ventaja y luego un punto de margen ("Ventaja" + punto). Construido con TDD.
class PuntajeTenis {
  PuntajeTenis({this.nombreJ1 = 'Jugador 1', this.nombreJ2 = 'Jugador 2'});

  final String nombreJ1;
  final String nombreJ2;

  int _a = 0; // puntos del jugador 1 en el juego actual
  int _b = 0; // puntos del jugador 2 en el juego actual
  int _juegosJ1 = 0;
  int _juegosJ2 = 0;
  int? _ganadorUltimoPunto;

  /// Jugadores numerados: `1` (nombreJ1) o `2` (nombreJ2).
  int? punto(int jugador) {
    if (jugador != 1 && jugador != 2) {
      throw ArgumentError('El jugador debe ser 1 o 2, recibido: $jugador');
    }
    if (jugador == 1) { _a++; } else { _b++; }

    int? ganador;
    if (_a >= 4 && _a - _b >= 2) {
      ganador = 1;
      _juegosJ1++;
      _a = 0; _b = 0;
    } else if (_b >= 4 && _b - _a >= 2) {
      ganador = 2;
      _juegosJ2++;
      _a = 0; _b = 0;
    }
    _ganadorUltimoPunto = ganador;
    return ganador;
  }

  int? get ganadorUltimoPunto => _ganadorUltimoPunto;
  int get juegosGanadosJ1 => _juegosJ1;
  int get juegosGanadosJ2 => _juegosJ2;

  /// Reinicia puntos, juegos y último ganador.
  void reiniciar() {
    _a = 0;
    _b = 0;
    _juegosJ1 = 0;
    _juegosJ2 = 0;
    _ganadorUltimoPunto = null;
  }

  /// Puntaje visible: `0-0`, `15-30`, `40-40`, `Deuce`, `Ventaja X`, ...
  String get puntaje {
    // Empate
    if (_a == _b) {
      if (_a == 3) return 'Deuce'; // 40-40
      if (_a >= 4) return 'Deuce';
      if (_a == 0) return '0-0';
      final p = _nombrePunto(_a);
      return '$p-$p';
    }
    // Ventaja (ambos llegaron a 40)
    if (_a >= 3 && _b >= 3) {
      return _a == _b + 1 ? 'Ventaja $nombreJ1' : 'Ventaja $nombreJ2';
    }
    // Puntaje normal (aún no hay ventaja posible)
    final pa = _nombrePunto(_a.clamp(0, 3));
    final pb = _nombrePunto(_b.clamp(0, 3));
    return '$pa-$pb';
  }

  String _nombrePunto(int p) => switch (p) {
        0 => '0',
        1 => '15',
        2 => '30',
        _ => '40',
      };
}
