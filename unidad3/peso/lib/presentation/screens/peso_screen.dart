  import 'package:flutter/material.dart';
  import 'package:flutter/services.dart';
  import 'package:peso/presentation/widgets/peso_painter.dart';

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}



class _PantallaPrincipalState extends State<PantallaPrincipal> {
  // ---------- CONTROLADORES ----------
  // Un TextEditingController permite leer y borrar lo que el usuario escribe.
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _pesoCtrl = TextEditingController();
  final TextEditingController _estaturaCtrl = TextEditingController();
  // ---------- VARIABLE DE ESTADO ----------
  // Texto que se muestra en la etiqueta de resultado. Empieza vacío.
  String _resultado = '';

  // dispose() se ejecuta cuando la pantalla se destruye.
  // Aquí liberamos la memoria que usan los controladores.
  @override
  void dispose() {
    _nombreCtrl.dispose();
    _pesoCtrl.dispose();
    _estaturaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }
}