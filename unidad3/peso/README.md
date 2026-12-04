# Calculadora de peso

Aplicación Flutter que calcula el **peso** de un cuerpo a partir de su masa y de
la gravedad del lugar:

```text
W = m · g
```

- `W`: peso en newtons (N)
- `m`: masa en kilogramos (kg)
- `g`: gravedad en metros sobre segundo al cuadrado (m/s²)

Ejemplo: una masa de `10 kg` en la Tierra (`g = 9.81 m/s²`) pesa
`98.10 N`.

## Funciones

- Captura nombre (opcional), masa y gravedad.
- Atajos para usar la gravedad de la Tierra, la Luna o Marte.
- Muestra el resultado con la sustitución de la fórmula.
- Guarda automáticamente el último cálculo con `shared_preferences`.
- Limpia los datos y el cálculo guardado.
- Ilustración de la fórmula dibujada con un `CustomPainter`.

## Estructura

```text
lib/
├── main.dart                         # Arranque e inyección de dependencias
├── data/
│   └── peso_prefs.dart               # Persistencia con shared_preferences
├── domain/
│   └── peso.dart                     # Modelo, fórmula y contrato del repositorio
├── usecase/
│   └── peso_usercase.dart            # Caso de uso: calcular y guardar
└── presentation/
    ├── screens/
    │   └── peso_screen.dart          # Pantalla principal
    └── widgets/
        └── peso_painter.dart         # Ilustración de la fórmula
```

La dependencia va de afuera hacia adentro:

```text
presentation → usecase → domain ← data
```

La capa de dominio no conoce Flutter ni `shared_preferences`; solo contiene la
regla de negocio y las abstracciones.

## Ejecutar

```bash
flutter pub get
flutter run
```

## Pruebas

```bash
flutter test
```
