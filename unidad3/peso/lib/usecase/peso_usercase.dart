import 'package:peso/domain/peso.dart';

/// Caso de uso: calcular el peso y recordar el último resultado.
class CalcularPesoUseCase {
  CalcularPesoUseCase(this._repositorio);

  final RepositorioPeso _repositorio;

  /// Calcula `masa × gravedad`, guarda el resultado y lo devuelve.
  Future<RegistroPeso> ejecutar({
    required String nombre,
    required double masaKg,
    required double gravedad,
  }) async {
    final pesoNewtons = calcularPeso(masaKg: masaKg, gravedad: gravedad);
    final registro = RegistroPeso(
      nombre: nombre.trim(),
      masaKg: masaKg,
      gravedad: gravedad,
      pesoNewtons: pesoNewtons,
      fecha: DateTime.now(),
    );

    await _repositorio.guardarUltimo(registro);
    return registro;
  }

  /// Recupera el cálculo guardado la última vez que se usó la aplicación.
  Future<RegistroPeso?> ultimoCalculo() => _repositorio.leerUltimo();

  /// Borra el cálculo guardado.
  Future<void> limpiarHistorial() => _repositorio.limpiar();
}
