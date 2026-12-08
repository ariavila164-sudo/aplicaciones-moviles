import 'package:flutter/material.dart';

import 'planificador_habitos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Planificador de hábitos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const PaginaHabitos(),
    );
  }
}

class PaginaHabitos extends StatefulWidget {
  const PaginaHabitos({super.key});

  @override
  State<PaginaHabitos> createState() => _PaginaHabitosState();
}

class _PaginaHabitosState extends State<PaginaHabitos> {
  final PlanificadorHabitos _planificador = PlanificadorHabitos();
  int _siguienteId = 1;

  static const _letrasDia = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  DateTime get _hoy {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  Future<void> _agregarHabito() async {
    final controlador = TextEditingController();
    final nombre = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nuevo hábito'),
        content: TextField(
          controller: controlador,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(hintText: 'Ej. Beber agua'),
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controlador.text),
            child: const Text('Agregar'),
          ),
        ],
      ),
    );
    if (nombre == null || nombre.trim().isEmpty) return;
    setState(() {
      _planificador.agregar('h${_siguienteId++}', nombre);
    });
  }

  void _alternar(String id, DateTime dia) {
    setState(() {
      if (_planificador.completado(id, dia)) {
        _planificador.desmarcar(id, dia);
      } else {
        _planificador.completar(id, dia);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ids = _planificador.ids;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Mis hábitos'),
      ),
      body: ids.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Aún no tienes hábitos.\nToca + para crear el primero.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
              itemCount: ids.length,
              itemBuilder: (_, i) => _tarjeta(ids[i]),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _agregarHabito,
        tooltip: 'Agregar hábito',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _tarjeta(String id) {
    final hoy = _hoy;
    final lunes = PlanificadorHabitos.lunesDe(hoy);
    final racha = _planificador.racha(id, hoy);
    final semana = _planificador.completadosEnSemana(id, hoy);
    final inicio30 = PlanificadorHabitos.sumarDias(hoy, -29);
    final tasa = _planificador.tasaCompletado(id, inicio30, 30);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _planificador.nombre(id),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: 'Eliminar',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => setState(() => _planificador.quitar(id)),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(7, (i) {
                final dia = PlanificadorHabitos.sumarDias(lunes, i);
                final hecho = _planificador.completado(id, dia);
                final esHoy = dia == hoy;
                return Column(
                  children: [
                    Text(
                      _letrasDia[i],
                      style: TextStyle(
                        fontWeight: esHoy ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    Checkbox(
                      value: hecho,
                      onChanged: (_) => _alternar(id, dia),
                    ),
                  ],
                );
              }),
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              children: [
                Chip(label: Text('Racha: $racha ${racha == 1 ? 'día' : 'días'}')),
                Chip(label: Text('Semana: $semana/7')),
                Chip(label: Text('30 días: ${(tasa * 100).round()}%')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
