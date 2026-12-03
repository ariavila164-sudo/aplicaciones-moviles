import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:los_cuatro_retos/app.dart';

void main() {
  testWidgets('el hub muestra las cuatro tarjetas de retos', (tester) async {
    tester.view.physicalSize = const Size(900, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const LosCuatroRetosApp());
    await tester.pumpAndSettle();

    expect(find.text('Cuatro'), findsOneWidget);
    expect(find.text('Cine según tu ánimo'), findsOneWidget);
    expect(find.text('Meme de gato'), findsOneWidget);
    expect(find.text('Clima minimalista'), findsOneWidget);
    expect(find.text('Crypto en vivo'), findsOneWidget);
    expect(find.text('APIs.'), findsOneWidget);
  });
}
