/// Biblioteca con préstamos de libros, plazo, retrasos y multas.
///
/// - Plazo por defecto: [Biblioteca.diasPrestamo] (14 días).
/// - Multa: [Biblioteca.tarifaPorDia] por día de retraso tras el vencimiento.
/// - Un libro tiene a lo más un préstamo activo. Construido con TDD. Dart puro.
class ErrorBiblioteca implements Exception {
  ErrorBiblioteca(this.codigo, this.mensaje);
  final String codigo;
  final String mensaje;

  @override
  String toString() => 'ErrorBiblioteca($codigo): $mensaje';
}

class Libro {
  const Libro({required this.id, required this.titulo, required this.autor});
  final String id;
  final String titulo;
  final String autor;
}

class Prestamo {
  Prestamo({
    required this.libroId,
    required this.usuario,
    required this.fechaPrestamo,
    required this.fechaVencimiento,
  });

  final String libroId;
  final String usuario;
  final DateTime fechaPrestamo;
  final DateTime fechaVencimiento;
  DateTime? fechaDevolucion;

  bool get activo => fechaDevolucion == null;
}

class ResultadoDevolucion {
  const ResultadoDevolucion({required this.diasRetraso, required this.multa});
  final int diasRetraso;
  final num multa;
}

class Biblioteca {
  static const int diasPrestamo = 14;
  static const num tarifaPorDia = 5;

  final Map<String, Libro> libros = {};
  final List<Prestamo> historial = [];

  Prestamo? _activo(String libroId) {
    for (final p in historial) {
      if (p.libroId == libroId && p.activo) return p;
    }
    return null;
  }

  void registrarLibro({required String id, required String titulo, required String autor}) {
    if (id.trim().isEmpty) throw ArgumentError('El id no puede estar vacío.');
    if (titulo.trim().isEmpty) throw ArgumentError('El título no puede estar vacío.');
    if (autor.trim().isEmpty) throw ArgumentError('El autor no puede estar vacío.');
    if (libros.containsKey(id)) throw ErrorBiblioteca('ID_OCUPADO', 'Ya hay un libro con id "$id"');
    libros[id] = Libro(id: id, titulo: titulo.trim(), autor: autor.trim());
  }

  String tituloDe(String id) {
    final libro = libros[id];
    if (libro == null) throw ErrorBiblioteca('NO_EXISTE', 'No existe el libro "$id"');
    return libro.titulo;
  }

  bool disponible(String id) {
    if (!libros.containsKey(id)) throw ErrorBiblioteca('NO_EXISTE', 'No existe el libro "$id"');
    return _activo(id) == null;
  }

  Prestamo prestar({required String id, required String usuario, required DateTime fecha}) {
    if (!libros.containsKey(id)) throw ErrorBiblioteca('NO_EXISTE', 'No existe el libro "$id"');
    if (usuario.trim().isEmpty) throw ArgumentError('El usuario no puede estar vacío.');
    if (_activo(id) != null) throw ErrorBiblioteca('YA_PRESTADO', 'El libro "$id" ya está prestado');

    final inicio = _dia(fecha);
    final prestamo = Prestamo(
      libroId: id,
      usuario: usuario.trim(),
      fechaPrestamo: inicio,
      fechaVencimiento: inicio.add(const Duration(days: diasPrestamo)),
    );
    historial.add(prestamo);
    return prestamo;
  }

  ResultadoDevolucion devolver({required String id, required DateTime fecha}) {
    final prestamo = _activo(id);
    if (prestamo == null) {
      if (!libros.containsKey(id)) throw ErrorBiblioteca('NO_EXISTE', 'No existe el libro "$id"');
      throw ErrorBiblioteca('NO_PRESTADO', 'El libro "$id" no está prestado');
    }
    final devolucion = _dia(fecha);
    if (devolucion.isBefore(prestamo.fechaPrestamo)) {
      throw ErrorBiblioteca('FECHA_INVALIDA', 'La devolución no puede ser antes del préstamo');
    }
    prestamo.fechaDevolucion = devolucion;

    final retrasoCrudo = devolucion.difference(prestamo.fechaVencimiento).inDays;
    final diasRetraso = retrasoCrudo > 0 ? retrasoCrudo : 0;
    return ResultadoDevolucion(diasRetraso: diasRetraso, multa: diasRetraso * tarifaPorDia);
  }

  List<Prestamo> prestadosA(String usuario) =>
      historial.where((p) => p.activo && p.usuario == usuario.trim()).toList(growable: false);

  List<Prestamo> retrasados(DateTime fecha) {
    final hoy = _dia(fecha);
    return historial
        .where((p) => p.activo && hoy.isAfter(p.fechaVencimiento))
        .toList(growable: false);
  }
}

DateTime _dia(DateTime d) => DateTime(d.year, d.month, d.day);
