import 'package:flutter/material.dart';

import 'puntaje_tenis.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Puntaje de tenis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const PaginaTenis(),
    );
  }
}

class PaginaTenis extends StatefulWidget {
  const PaginaTenis({super.key});

  @override
  State<PaginaTenis> createState() => _PaginaTenisState();
}

class _PaginaTenisState extends State<PaginaTenis> {
  final PuntajeTenis _juego = PuntajeTenis();

  void _punto(int jugador) {
    final ganador = _juego.punto(jugador);
    setState(() {});
    if (ganador != null) {
      final nombre = ganador == 1 ? _juego.nombreJ1 : _juego.nombreJ2;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('¡Juego para $nombre!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: tema.colorScheme.inversePrimary,
        title: const Text('Puntaje de tenis'),
        actions: [
          IconButton(
            tooltip: 'Reiniciar',
            icon: const Icon(Icons.restart_alt),
            onPressed: () => setState(_juego.reiniciar),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _marcador(_juego.nombreJ1, _juego.juegosGanadosJ1),
                _marcador(_juego.nombreJ2, _juego.juegosGanadosJ2),
              ],
            ),
            const SizedBox(height: 32),
            Text('Juegos ganados', textAlign: TextAlign.center, style: tema.textTheme.labelLarge),
            const SizedBox(height: 24),
            Text(
              _juego.puntaje,
              textAlign: TextAlign.center,
              style: tema.textTheme.displayMedium,
            ),
            const SizedBox(height: 40),
            FilledButton(
              onPressed: () => _punto(1),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text('Punto para ${_juego.nombreJ1}'),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.tonal(
              onPressed: () => _punto(2),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text('Punto para ${_juego.nombreJ2}'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _marcador(String nombre, int juegos) => Column(
        children: [
          Text(nombre, style: Theme.of(context).textTheme.titleMedium),
          Text('$juegos', style: Theme.of(context).textTheme.displaySmall),
        ],
      );
}
