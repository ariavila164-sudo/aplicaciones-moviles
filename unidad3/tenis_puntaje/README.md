# Puntaje de Tenis

Proyecto Flutter (Dart puro): puntuación clásica de un **juego de tenis**. Puntos 0/15/30/40, empates 15-15 / 30-30 / 40-40, **Deuce**, **Ventaja**, ganar con margen de dos, reset, validación; contadores de juegos. No es Lotería; tema libre.

## Cómo ejecutar

```bash
flutter test
flutter test --reporter expanded   # ver cada caso
```

Ciclo TDD seguido en cada funcionalidad: **rojo** (prueba que falla) → **verde** (código mínimo que pasa) → **refactor**.

## Pruebas (16)

### `test/puntaje_tenis_test.dart`

1. el juego empieza en 0-0
2. el primer punto da 15-0
3. dos puntos da 30-0
4. tres puntos da 40-0
5. empates se llaman 15-15, 30-30
6. 40-40 es Deuce
7. ventaja para el jugador 1 tras un punto en Deuce
8. ventaja para el jugador 2 y regreso a Deuce si el rival empata
9. en Deuce no se gana con un punto; hace falta dos de ventaja
10. se gana con margen de dos desde 40-30
11. no se gana con 40-30 si el rival anota (va a Deuce)
12. tras ganar un juego se reinicia el puntaje
13. se gana con 40-15 + punto (margen dos desde tres puntos a uno)
14. cada punto válido alterna quién marcó
15. jugador inválido lanza ArgumentError
16. juegos ganados se cuentan por jugador

> Las capturas por prueba quedan para que las tomes tú; no se incluyen imágenes.
