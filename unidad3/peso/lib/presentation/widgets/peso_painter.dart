import 'package:flutter/material.dart';

/// Ilustración que resume la fórmula del peso: `W = m · g`.
class PesoIlustracion extends StatelessWidget {
  const PesoIlustracion({
    super.key,
    required this.masa,
    required this.gravedad,
  });

  final double masa;
  final double gravedad;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: CustomPaint(
        painter: PesoPainter(masa: masa, gravedad: gravedad),
        child: const SizedBox.expand(),
      ),
    );
  }
}

/// Dibuja un planeta, una flecha de gravedad y la fórmula del peso.
class PesoPainter extends CustomPainter {
  PesoPainter({required this.masa, required this.gravedad});

  final double masa;
  final double gravedad;

  static const Color _indigoOscuro = Color(0xFF283593);
  static const Color _indigo = Color(0xFF3949AB);
  static const Color _indigoClaro = Color(0xFF9FA8DA);
  static const Color _texto = Color(0xFF1A237E);
  static const Color _textoSuave = Color(0xFF5C6BC0);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final fondo = RRect.fromRectAndRadius(
      rect.deflate(1),
      const Radius.circular(18),
    );

    canvas.drawRRect(
      fondo,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFE8EAF6), Color(0xFFF7F8FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(rect),
    );
    canvas.drawRRect(
      fondo,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = const Color(0xFFC5CAE9),
    );

    final centroPlaneta = Offset(size.width * 0.23, size.height * 0.53);
    final radio = size.height * 0.25;

    // Planeta.
    canvas.drawCircle(centroPlaneta, radio, Paint()..color = _indigo);
    canvas.drawCircle(
      Offset(centroPlaneta.dx - radio * 0.28, centroPlaneta.dy - radio * 0.28),
      radio * 0.58,
      Paint()..color = const Color(0xFF5C6BC0),
    );

    // Cráteres decorativos.
    final crater = Paint()..color = _indigoOscuro.withValues(alpha: 0.35);
    canvas.drawCircle(
      Offset(centroPlaneta.dx + radio * 0.30, centroPlaneta.dy + radio * 0.15),
      radio * 0.16,
      crater,
    );
    canvas.drawCircle(
      Offset(centroPlaneta.dx - radio * 0.15, centroPlaneta.dy + radio * 0.45),
      radio * 0.10,
      crater,
    );

    // Anillo del planeta.
    canvas.save();
    canvas.translate(centroPlaneta.dx, centroPlaneta.dy);
    canvas.rotate(-0.28);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: radio * 2.9, height: radio),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..color = _indigoClaro,
    );
    canvas.restore();

    // Flecha que representa la gravedad.
    final xFlecha = size.width * 0.43;
    final punta = Offset(xFlecha, size.height * 0.72);
    final inicio = Offset(xFlecha, size.height * 0.24);
    final pincelFlecha = Paint()
      ..color = _indigoOscuro
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(inicio, punta, pincelFlecha);
    final camino = Path()
      ..moveTo(punta.dx - 7, punta.dy - 9)
      ..lineTo(punta.dx, punta.dy)
      ..lineTo(punta.dx + 7, punta.dy - 9);
    canvas.drawPath(
      camino,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = _indigoOscuro,
    );

    // Etiqueta "g" junto a la flecha.
    _texto(
      canvas,
      'g',
      Offset(xFlecha + 10, size.height * 0.42),
      tamano: 16,
      color: _indigoOscuro,
      negrita: true,
    );

    // Fórmula y valores.
    final xTexto = size.width * 0.53;
    _texto(
      canvas,
      'W = m · g',
      Offset(xTexto, size.height * 0.20),
      tamano: 24,
      color: _texto,
      negrita: true,
    );
    _texto(
      canvas,
      '${_numero(masa, respaldo: 'm')} kg × '
      '${_numero(gravedad, respaldo: 'g')} m/s²',
      Offset(xTexto, size.height * 0.43),
      tamano: 12,
      color: _textoSuave,
    );
    _texto(
      canvas,
      'Peso en newtons (N)',
      Offset(xTexto, size.height * 0.62),
      tamano: 12,
      color: _textoSuave,
    );
  }

  String _numero(double valor, {required String respaldo}) {
    if (valor <= 0) {
      return respaldo;
    }
    final texto = valor.toStringAsFixed(2);
    return texto.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  void _texto(
    Canvas canvas,
    String contenido,
    Offset posicion, {
    required double tamano,
    required Color color,
    bool negrita = false,
  }) {
    final pintor = TextPainter(
      text: TextSpan(
        text: contenido,
        style: TextStyle(
          color: color,
          fontSize: tamano,
          fontWeight: negrita ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    pintor.paint(canvas, posicion);
  }

  @override
  bool shouldRepaint(covariant PesoPainter oldDelegate) {
    return oldDelegate.masa != masa || oldDelegate.gravedad != gravedad;
  }
}
