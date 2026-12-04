import 'package:flutter/material.dart';
import 'package:peso/data/peso_prefs.dart';
import 'package:peso/presentation/screens/peso_screen.dart';
import 'package:peso/usecase/peso_usercase.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferencias = await SharedPreferences.getInstance();
  final calcularPeso = CalcularPesoUseCase(PesoPrefs(preferencias));

  runApp(MainApp(calcularPeso: calcularPeso));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.calcularPeso});

  final CalcularPesoUseCase calcularPeso;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de peso',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: PantallaPrincipal(calcularPeso: calcularPeso),
    );
  }
}
