/// Planificador de hábitos con registro diario y métricas simples.
///
/// Un hábito se marca por día (la hora no importa); "racha" son días
/// consecutivos completados; `completadosEnSemana` (lunes–domingo);
/// `tasaCompletado`. Construido con TDD. Sin Flutter: Dart puro.
class ErrorHabito implements Exception {
  ErrorHabito(this.codigo, this.mensaje);
  final String codigo;
  final String mensaje;

  @override
  String toString() => 'ErrorHabito($codigo): $mensaje';
}

class _Habito {
  _Habito(this.id, this.nombre);
  final String id;
  String nombre;
  final Set<String> completados = <String>{}; // claves 'yyyy-mm-dd'
}

class PlanificadorHabitos {
  final Map<String, _Habito> _habitos = {};

  _Habito _buscar(String id) {
    final h = _habitos[id];
    if (h == null) throw ErrorHabito('NO_EXISTE', 'No existe el hábito "$id"');
    return h;
  }

  bool contiene(String id) => _habitos.containsKey(id);

  String nombre(String id) => _buscar(id).nombre;

  void agregar(String id, String nombre) {
    if (id.trim().isEmpty) throw ArgumentError('El id no puede estar vacío.');
    if (nombre.trim().isEmpty) throw ArgumentError('El nombre no puede estar vacío.');
    if (_habitos.containsKey(id)) {
      throw ErrorHabito('ID_OCUPADO', 'Ya hay un hábito con id "$id"');
    }
    _habitos[id] = _Habito(id, nombre.trim());
  }

  void quitar(String id) => _habitos.remove(id);

  void completar(String id, DateTime dia) {
    _buscar(id).completados.add(_claveFecha(dia));
  }

  void desmarcar(String id, DateTime dia) {
    _buscar(id).completados.remove(_claveFecha(dia));
  }

  bool completado(String id, DateTime dia) =>
      _buscar(id).completados.contains(_claveFecha(dia));

  /// Claves 'yyyy-mm-dd' de los días completados (ordenadas).
  List<String> completados(String id) {
    final lista = _buscar(id).completados.toList()..sort();
    return lista;
  }

  /// Días consecutivos completados hasta [hasta] (incluida, si está marcada).
  int racha(String id, DateTime hasta) {
    final marcas = _buscar(id).completados;
    var dias = 0;
    var cursor = _dia(hasta);
    while (marcas.contains(_claveFecha(cursor))) {
      dias++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return dias;
  }

  /// Días completados en la semana (lunes–domingo) que contiene a [dia].
  int completadosEnSemana(String id, DateTime dia) {
    final marcas = _buscar(id).completados;
    final actual = _dia(dia);
    final lunes = actual.subtract(Duration(days: actual.weekday - 1));
    var total = 0;
    for (final clave in marcas) {
      final fecha = DateTime.parse(clave);
      final diferencia = _dia(fecha).difference(lunes).inDays;
      if (diferencia >= 0 && diferencia < 7) total++;
    }
    return total;
  }

  /// Fracción de días completados en un periodo de [dias] días desde [inicio].
  double tasaCompletado(String id, DateTime inicio, int dias) {
    if (dias <= 0) throw ArgumentError('dias debe ser positivo.');
    final marcas = _buscar(id).completados;
    final inicioDia = _dia(inicio);
    var total = 0;
    for (var i = 0; i < dias; i++) {
      final dia = inicioDia.add(Duration(days: i));
      if (marcas.contains(_claveFecha(dia))) total++;
    }
    return total / dias;
  }
}

DateTime _dia(DateTime d) => DateTime(d.year, d.month, d.day);

String _claveFecha(DateTime d) {
  final dia = _dia(d);
  final y = dia.year.toString().padLeft(4, '0');
  final m = dia.month.toString().padLeft(2, '0');
  final dd = dia.day.toString().padLeft(2, '0');
  return '$y-$m-$dd';
}
