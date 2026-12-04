import 'package:peso/domain/peso.dart';

class CalcularPesoUseCase {
  CalcularPesoUseCase(this._repositorio);

  final RepositorioPeso _repositorio;

  Future<RegistroPeso> ejecutar({
    required double masaKg,
    required double gravedad,
  }) async {
    final pesoNewtons = calcularPeso(masaKg: masaKg, gravedad: gravedad);
    final registro = RegistroPeso(
      masaKg: masaKg,
      gravedad: gravedad,
      pesoNewtons: pesoNewtons,
    );

    await _repositorio.guardarUltimo(registro);
    return registro;
  }

  Future<RegistroPeso?> ultimoCalculo() => _repositorio.leerUltimo();

  Future<void> limpiarHistorial() => _repositorio.limpiar();
}
