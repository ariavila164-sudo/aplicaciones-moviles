# Calculadora de peso

Aplicación Flutter que calcula el peso con la fórmula:

```text
W = m · g
```

- `W`: peso en newtons (N)
- `m`: masa en kilogramos (kg)
- `g`: gravedad en m/s²

## Uso

1. Escribe la masa.
2. Escribe la gravedad.
3. Presiona **Calcular peso**.
4. El resultado aparece en una ventana emergente.

## Estructura

```text
lib/
├── main.dart
├── data/
│   └── peso_prefs.dart
├── domain/
│   └── peso.dart
├── usecase/
│   └── peso_usercase.dart
└── presentation/
    └── screens/
        └── peso_screen.dart
```

## Ejecutar

```bash
flutter pub get
flutter run
```

## Pruebas

```bash
flutter test
```
