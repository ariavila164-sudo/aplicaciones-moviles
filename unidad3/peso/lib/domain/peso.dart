/// Modelo y reglas de negocio para calcular el peso de un cuerpo.
///
/// La fórmula física es:
///
///     W = m · g
///
/// donde `W` es el peso en newtons (N), `m` la masa en kilogramos (kg)
/// y `g` la aceleración de la gravedad en metros sobre segundo al cuadrado
/// (m/s²).
library;

/// Gravedad aproximada en la superficie de la Tierra.
const double gravedadTierra = 9.81;

/// Gravedad aproximada en la superficie de la Luna.
const double gravedadLuna = 1.62;

/// Gravedad aproximada en la superficie de Marte.
const double gravedadMarte = 3.71;

/// Calcula el peso de un cuerpo a partir de su masa y la gravedad.
///
/// Lanza [ArgumentError] si la masa o la gravedad no son mayores que cero.
double calcularPeso({required double masaKg, required double gravedad}) {
  if (masaKg <= 0) {
    throw ArgumentError.value(
      masaKg,
      'masaKg',
      'La masa debe ser mayor que cero.',
    );
  }
  if (gravedad <= 0) {
    throw ArgumentError.value(
      gravedad,
      'gravedad',
      'La gravedad debe ser mayor que cero.',
    );
  }

  return masaKg * gravedad;
}

/// Resultado de un cálculo de peso que además se puede guardar en el teléfono.
class RegistroPeso {
  const RegistroPeso({
    required this.nombre,
    required this.masaKg,
    required this.gravedad,
    required this.pesoNewtons,
    required this.fecha,
  });

  final String nombre;
  final double masaKg;
  final double gravedad;
  final double pesoNewtons;
  final DateTime fecha;

  /// Convierte el registro a un mapa que se puede guardar como JSON.
  Map<String, Object?> toJson() {
    return {
      'nombre': nombre,
      'masaKg': masaKg,
      'gravedad': gravedad,
      'pesoNewtons': pesoNewtons,
      'fecha': fecha.toIso8601String(),
    };
  }

  /// Reconstruye un registro desde el JSON guardado.
  factory RegistroPeso.fromJson(Map<String, Object?> json) {
    return RegistroPeso(
      nombre: (json['nombre'] as String?) ?? '',
      masaKg: (json['masaKg'] as num?)?.toDouble() ?? 0,
      gravedad: (json['gravedad'] as num?)?.toDouble() ?? 0,
      pesoNewtons: (json['pesoNewtons'] as num?)?.toDouble() ?? 0,
      fecha:
          DateTime.tryParse((json['fecha'] as String?) ?? '') ?? DateTime.now(),
    );
  }
}

/// Contrato que debe cumplir cualquier almacenamiento de cálculos.
///
/// La capa de casos de uso depende de esta abstracción y no de
/// `shared_preferences`, lo que permite cambiar la persistencia sin tocar
/// la lógica de negocio.
abstract class RepositorioPeso {
  Future<void> guardarUltimo(RegistroPeso registro);

  Future<RegistroPeso?> leerUltimo();

  Future<void> limpiar();
}
