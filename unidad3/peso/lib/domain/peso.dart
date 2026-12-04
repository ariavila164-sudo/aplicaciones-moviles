double calcularPeso({required double masaKg, required double gravedad}) {
  if (masaKg <= 0) {
    throw ArgumentError('La masa debe ser mayor que cero.');
  }
  if (gravedad <= 0) {
    throw ArgumentError('La gravedad debe ser mayor que cero.');
  }

  return masaKg * gravedad;
}

class RegistroPeso {
  const RegistroPeso({
    required this.masaKg,
    required this.gravedad,
    required this.pesoNewtons,
  });

  final double masaKg;
  final double gravedad;
  final double pesoNewtons;

  Map<String, Object?> toJson() {
    return {'masaKg': masaKg, 'gravedad': gravedad, 'pesoNewtons': pesoNewtons};
  }

  factory RegistroPeso.fromJson(Map<String, Object?> json) {
    return RegistroPeso(
      masaKg: (json['masaKg'] as num?)?.toDouble() ?? 0,
      gravedad: (json['gravedad'] as num?)?.toDouble() ?? 0,
      pesoNewtons: (json['pesoNewtons'] as num?)?.toDouble() ?? 0,
    );
  }
}

abstract class RepositorioPeso {
  Future<void> guardarUltimo(RegistroPeso registro);

  Future<RegistroPeso?> leerUltimo();

  Future<void> limpiar();
}
