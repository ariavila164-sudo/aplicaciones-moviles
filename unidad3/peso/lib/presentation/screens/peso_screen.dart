import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:peso/usecase/peso_usercase.dart';

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key, required this.calcularPeso});

  final CalcularPesoUseCase calcularPeso;

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  final TextEditingController _masaCtrl = TextEditingController();
  final TextEditingController _gravedadCtrl = TextEditingController(
    text: '9.81',
  );

  @override
  void initState() {
    super.initState();
    _cargarUltimo();
  }

  @override
  void dispose() {
    _masaCtrl.dispose();
    _gravedadCtrl.dispose();
    super.dispose();
  }

  Future<void> _cargarUltimo() async {
    final ultimo = await widget.calcularPeso.ultimoCalculo();
    if (!mounted || ultimo == null) {
      return;
    }

    setState(() {
      _masaCtrl.text = _numero(ultimo.masaKg);
      _gravedadCtrl.text = _numero(ultimo.gravedad);
    });
  }

  Future<void> _calcular() async {
    FocusScope.of(context).unfocus();

    final masa = _leerNumero(_masaCtrl.text);
    final gravedad = _leerNumero(_gravedadCtrl.text);

    if (masa <= 0 || gravedad <= 0) {
      _mostrarDialogo(
        'Datos incompletos',
        'Escribe una masa y una gravedad mayores que cero.',
      );
      return;
    }

    try {
      final registro = await widget.calcularPeso.ejecutar(
        masaKg: masa,
        gravedad: gravedad,
      );

      if (!mounted) {
        return;
      }

      _mostrarDialogo(
        'Resultado',
        'El peso es: ${registro.pesoNewtons.toStringAsFixed(2)} N',
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      _mostrarDialogo('Error', 'No se pudo calcular el peso.');
    }
  }

  void _mostrarDialogo(String titulo, String contenido) {
    showDialog<void>(
      context: context,
      builder: (BuildContext contexto) {
        return AlertDialog(
          title: Text(titulo),
          content: Text(contenido),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(contexto).pop(),
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }

  double _leerNumero(String texto) {
    return double.tryParse(texto.trim().replaceAll(',', '.')) ?? 0;
  }

  String _numero(double valor) {
    final texto = valor.toStringAsFixed(2);
    return texto.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calcular peso')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _masaCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: const InputDecoration(labelText: 'Masa (kg)'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _gravedadCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: const InputDecoration(labelText: 'Gravedad (m/s²)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calcular,
              child: const Text('Calcular peso'),
            ),
          ],
        ),
      ),
    );
  }
}
