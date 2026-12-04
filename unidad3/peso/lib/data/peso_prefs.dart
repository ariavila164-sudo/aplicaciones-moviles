import 'dart:convert';

import 'package:peso/domain/peso.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Guarda el último cálculo en el almacenamiento local del dispositivo.
class PesoPrefs implements RepositorioPeso {
  PesoPrefs(this._prefs);

  final SharedPreferences _prefs;

  static const String _clave = 'ultimo_calculo_peso_v1';

  @override
  Future<void> guardarUltimo(RegistroPeso registro) async {
    await _prefs.setString(_clave, jsonEncode(registro.toJson()));
  }

  @override
  Future<RegistroPeso?> leerUltimo() async {
    final texto = _prefs.getString(_clave);
    if (texto == null) {
      return null;
    }

    try {
      final json = jsonDecode(texto);
      if (json is! Map) {
        return null;
      }
      return RegistroPeso.fromJson(json.cast<String, Object?>());
    } catch (_) {
      // Si el dato guardado está dañado, se ignora y se empieza limpio.
      return null;
    }
  }

  @override
  Future<void> limpiar() async {
    await _prefs.remove(_clave);
  }
}
