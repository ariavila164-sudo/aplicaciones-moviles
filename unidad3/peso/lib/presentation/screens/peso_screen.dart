import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:peso/domain/peso.dart';
import 'package:peso/presentation/widgets/peso_painter.dart';
import 'package:peso/usecase/peso_usercase.dart';

/// Pantalla principal de la calculadora.
///
/// Captura masa y gravedad, llama al caso de uso y muestra el peso en newtons.
class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key, required this.calcularPeso});

  final CalcularPesoUseCase calcularPeso;

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _masaCtrl = TextEditingController();
  final TextEditingController _gravedadCtrl = TextEditingController();

  String _resultado = '';
  RegistroPeso? _ultimo;
  bool _cargando = true;
  bool _calculando = false;

  @override
  void initState() {
    super.initState();
    _gravedadCtrl.text = _numero(gravedadTierra);
    _recuperarUltimo();
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _masaCtrl.dispose();
    _gravedadCtrl.dispose();
    super.dispose();
  }

  double get _masaActual => _leerNumero(_masaCtrl.text);

  double get _gravedadActual => _leerNumero(_gravedadCtrl.text);

  Future<void> _recuperarUltimo() async {
    final ultimo = await widget.calcularPeso.ultimoCalculo();
    if (!mounted) {
      return;
    }

    if (ultimo == null) {
      setState(() => _cargando = false);
      return;
    }

    _nombreCtrl.text = ultimo.nombre;
    _masaCtrl.text = _numero(ultimo.masaKg);
    _gravedadCtrl.text = _numero(ultimo.gravedad);

    setState(() {
      _ultimo = ultimo;
      _resultado = _mensaje(ultimo);
      _cargando = false;
    });
  }

  Future<void> _calcular() async {
    FocusScope.of(context).unfocus();

    final masa = _masaActual;
    final gravedad = _gravedadActual;

    if (masa <= 0 || gravedad <= 0) {
      _mostrarDialogo(
        'Datos incompletos',
        'Escribe una masa y una gravedad mayores que cero.\n\n'
            'Ejemplo: masa 10 kg y gravedad 9.81 m/s².',
      );
      return;
    }

    setState(() => _calculando = true);

    try {
      final registro = await widget.calcularPeso.ejecutar(
        nombre: _nombreCtrl.text,
        masaKg: masa,
        gravedad: gravedad,
      );

      if (!mounted) {
        return;
      }

      final mensaje = _mensaje(registro);
      setState(() {
        _ultimo = registro;
        _resultado = mensaje;
        _calculando = false;
      });

      await _mostrarDialogo('Resultado', mensaje);
    } on ArgumentError catch (error) {
      if (!mounted) {
        return;
      }
      setState(() => _calculando = false);
      _mostrarDialogo('Datos inválidos', '${error.message}');
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() => _calculando = false);
      _mostrarDialogo(
        'No se pudo calcular',
        'Ocurrió un error al guardar el resultado. Intenta de nuevo.',
      );
    }
  }

  Future<void> _limpiar() async {
    FocusScope.of(context).unfocus();

    _nombreCtrl.clear();
    _masaCtrl.clear();
    _gravedadCtrl.text = _numero(gravedadTierra);

    setState(() {
      _resultado = '';
      _ultimo = null;
    });

    await widget.calcularPeso.limpiarHistorial();
  }

  void _usarGravedad(double valor) {
    _gravedadCtrl.text = _numero(valor);
    setState(() {});
  }

  void _salir() {
    SystemNavigator.pop();
  }

  String _mensaje(RegistroPeso registro) {
    final saludo = registro.nombre.isEmpty
        ? ''
        : 'Hola, ${registro.nombre}.\n\n';
    final peso = registro.pesoNewtons.toStringAsFixed(2);

    return '$saludo'
        'Masa: ${_numero(registro.masaKg)} kg\n'
        'Gravedad: ${_numero(registro.gravedad)} m/s²\n'
        'Peso: $peso N\n\n'
        'W = ${_numero(registro.masaKg)} × '
        '${_numero(registro.gravedad)} = $peso N';
  }

  String _numero(double valor) {
    final texto = valor.toStringAsFixed(2);
    return texto.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  double _leerNumero(String texto) {
    return double.tryParse(texto.trim().replaceAll(',', '.')) ?? 0;
  }

  Future<void> _mostrarDialogo(String titulo, String contenido) {
    return showDialog<void>(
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

  Widget _chipGravedad(String etiqueta, double valor) {
    final seleccionado = (_gravedadActual - valor).abs() < 0.001;

    return ChoiceChip(
      label: Text('$etiqueta · ${_numero(valor)}'),
      selected: seleccionado,
      onSelected: (_) => _usarGravedad(valor),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de peso'),
        centerTitle: true,
        backgroundColor: colores.primary,
        foregroundColor: colores.onPrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PesoIlustracion(masa: _masaActual, gravedad: _gravedadActual),
              const SizedBox(height: 20),

              Text(
                'Captura tus datos',
                style: tema.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colores.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'El peso se calcula multiplicando la masa por la gravedad.',
                style: tema.textTheme.bodyMedium?.copyWith(
                  color: colores.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _nombreCtrl,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Nombre (opcional)',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _masaCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                ],
                textInputAction: TextInputAction.next,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Masa',
                  helperText: 'Ejemplo: 10',
                  suffixText: 'kg',
                  prefixIcon: Icon(Icons.scale_outlined),
                  border: OutlineInputBorder(),
                ),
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
                textInputAction: TextInputAction.done,
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _calcular(),
                decoration: const InputDecoration(
                  labelText: 'Gravedad',
                  helperText: 'Tierra 9.81 · Luna 1.62 · Marte 3.71',
                  suffixText: 'm/s²',
                  prefixIcon: Icon(Icons.public),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _chipGravedad('Tierra', gravedadTierra),
                  _chipGravedad('Luna', gravedadLuna),
                  _chipGravedad('Marte', gravedadMarte),
                ],
              ),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: _calculando ? null : _calcular,
                icon: _calculando
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colores.onPrimary,
                        ),
                      )
                    : const Icon(Icons.calculate_outlined),
                label: Text(_calculando ? 'Calculando…' : 'Calcular peso'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colores.primary,
                  foregroundColor: colores.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 12),

              OutlinedButton.icon(
                onPressed: _limpiar,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Limpiar datos'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colores.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 12),

              TextButton.icon(
                onPressed: _salir,
                icon: const Icon(Icons.exit_to_app),
                label: const Text('Salir'),
                style: TextButton.styleFrom(
                  foregroundColor: colores.error,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: colores.primaryContainer.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: colores.primary.withValues(alpha: 0.25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.speed, color: colores.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Resultado',
                          style: tema.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colores.primary,
                          ),
                        ),
                        if (_cargando) ...[
                          const Spacer(),
                          const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 10),
                    SelectableText(
                      _resultado.isEmpty
                          ? 'Aquí aparecerá el peso calculado.'
                          : _resultado,
                      style: tema.textTheme.bodyLarge?.copyWith(
                        height: 1.45,
                        color: _resultado.isEmpty
                            ? colores.onSurfaceVariant
                            : colores.onSurface,
                      ),
                    ),
                    if (_ultimo != null) ...[
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.save_outlined,
                            size: 16,
                            color: colores.onSurfaceVariant,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'El último cálculo se guardó automáticamente '
                              'en este dispositivo.',
                              style: tema.textTheme.bodySmall?.copyWith(
                                color: colores.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),

              Text(
                'Recuerda: el peso es una fuerza y se mide en newtons (N). '
                'La masa es la cantidad de materia y se mide en kilogramos (kg). '
                'Por eso un mismo cuerpo pesa distinto en la Tierra, la Luna o Marte.',
                textAlign: TextAlign.center,
                style: tema.textTheme.bodySmall?.copyWith(
                  color: colores.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
