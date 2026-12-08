import 'package:flutter/material.dart';

import 'biblioteca_prestamos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biblioteca',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PaginaBiblioteca(),
    );
  }
}

class PaginaBiblioteca extends StatefulWidget {
  const PaginaBiblioteca({super.key});

  @override
  State<PaginaBiblioteca> createState() => _PaginaBibliotecaState();
}

class _PaginaBibliotecaState extends State<PaginaBiblioteca> {
  final Biblioteca _bib = Biblioteca();
  int _siguienteId = 1;
  late DateTime _hoy = _soloDia(DateTime.now());

  static DateTime _soloDia(DateTime d) => DateTime(d.year, d.month, d.day);

  static String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  void _aviso(String texto) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<String?> _pedirTexto(String titulo, String pista) {
    final c = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(titulo),
        content: TextField(
          controller: c,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(hintText: pista),
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: const Text('Aceptar')),
        ],
      ),
    );
  }

  Future<void> _registrarLibro() async {
    final titulo = await _pedirTexto('Título del libro', 'Ej. Pedro Páramo');
    if (titulo == null || titulo.trim().isEmpty || !mounted) return;
    final autor = await _pedirTexto('Autor', 'Ej. Juan Rulfo');
    if (autor == null || autor.trim().isEmpty) return;
    setState(() {
      _bib.registrarLibro(id: 'L${_siguienteId++}', titulo: titulo, autor: autor);
    });
  }

  Future<void> _prestar(String id) async {
    final usuario = await _pedirTexto('¿A quién se presta?', 'Nombre del usuario');
    if (usuario == null || usuario.trim().isEmpty) return;
    try {
      setState(() => _bib.prestar(id: id, usuario: usuario, fecha: _hoy));
    } on ErrorBiblioteca catch (e) {
      _aviso(e.mensaje);
    }
  }

  void _devolver(String id) {
    try {
      late ResultadoDevolucion r;
      setState(() => r = _bib.devolver(id: id, fecha: _hoy));
      _aviso(r.diasRetraso == 0
          ? 'Devuelto a tiempo.'
          : 'Devuelto con ${r.diasRetraso} días de retraso. Multa: \$${r.multa}');
    } on ErrorBiblioteca catch (e) {
      _aviso(e.mensaje);
    }
  }

  Future<void> _cambiarFecha() async {
    final f = await showDatePicker(
      context: context,
      initialDate: _hoy,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      helpText: 'Fecha de hoy (simulada)',
    );
    if (f != null) setState(() => _hoy = _soloDia(f));
  }

  @override
  Widget build(BuildContext context) {
    final libros = _bib.libros.values.toList();
    final prestados = libros.where((l) => !_bib.disponible(l.id)).length;
    final retrasados = _bib.retrasados(_hoy).length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Biblioteca'),
        actions: [
          TextButton.icon(
            onPressed: _cambiarFecha,
            icon: const Icon(Icons.event),
            label: Text(_fmt(_hoy)),
          ),
        ],
      ),
      body: libros.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('No hay libros.\nToca + para registrar el primero.',
                    textAlign: TextAlign.center),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Wrap(spacing: 8, children: [
                    Chip(label: Text('Libros: ${libros.length}')),
                    Chip(label: Text('Prestados: $prestados')),
                    Chip(
                      label: Text('Retrasados: $retrasados'),
                      backgroundColor:
                          retrasados > 0 ? Theme.of(context).colorScheme.errorContainer : null,
                    ),
                  ]),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: libros.length,
                    itemBuilder: (_, i) => _fila(libros[i]),
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _registrarLibro,
        tooltip: 'Registrar libro',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _fila(Libro libro) {
    final p = _bib.prestamoActivo(libro.id);
    final retraso = p == null ? 0 : _bib.diasRetrasoAl(p, _hoy);
    final error = Theme.of(context).colorScheme.error;

    return ListTile(
      leading: Icon(p == null ? Icons.menu_book : Icons.bookmark, color: retraso > 0 ? error : null),
      title: Text(libro.titulo),
      subtitle: Text(
        p == null
            ? '${libro.autor} · Disponible'
            : '${libro.autor}\nPrestado a ${p.usuario} · vence ${_fmt(p.fechaVencimiento)}'
                '${retraso > 0 ? '\nRetraso: $retraso días · multa \$${retraso * Biblioteca.tarifaPorDia}' : ''}',
        style: retraso > 0 ? TextStyle(color: error) : null,
      ),
      isThreeLine: p != null,
      trailing: p == null
          ? FilledButton(onPressed: () => _prestar(libro.id), child: const Text('Prestar'))
          : OutlinedButton(onPressed: () => _devolver(libro.id), child: const Text('Devolver')),
    );
  }
}
