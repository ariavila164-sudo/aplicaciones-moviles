# Puntaje de Tenis

Proyecto Flutter (Dart puro): puntuación clásica de un **juego de tenis**. Puntos 0/15/30/40, empates 15-15 / 30-30 / 40-40, **Deuce**, **Ventaja**, ganar con margen de dos, reset, validación; contadores de juegos. No es Lotería; tema libre.


## Pruebas (16)

### `test/puntaje_tenis_test.dart`

1. el juego empieza en 0-0
![alt text](image.png)
2. el primer punto da 15-0
![alt text](image-1.png)
3. dos puntos da 30-0
4. tres puntos da 40-0
5. empates se llaman 15-15, 30-30
6. 40-40 es Deuce
7. ventaja para el jugador 1 tras un punto en Deuce
8. ventaja para el jugador 2 y regreso a Deuce si el rival empata
9. en Deuce no se gana con un punto; hace falta dos de ventaja
10. se gana con margen de dos desde 40-30

> Las capturas por prueba quedan para que las tomes tú; no se incluyen imágenes.
