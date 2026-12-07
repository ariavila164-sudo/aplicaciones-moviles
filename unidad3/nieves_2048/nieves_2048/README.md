# Nieves 2048

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

### `test/grid_test.dart`

✅ 2 casos en verde.

✅ 1. moverIzquierda aplica el movimiento a las 4 filas

![moverIzquierda aplica el movimiento a las 4 filas](capturas/tests/casos/test_grid_test__01.png)

✅ 2. moverDerecha empuja las fichas hacia el lado opuesto

![moverDerecha empuja las fichas hacia el lado opuesto](capturas/tests/casos/test_grid_test__02.png)

### `test/motor_2048_test.dart`

✅ 6 casos en verde.

✅ 1. compactarFila quita los huecos y mantiene el orden

![compactarFila quita los huecos y mantiene el orden](capturas/tests/casos/test_motor_2048_test__01.png)

✅ 2. compactarFila sin huecos no cambia nada

![compactarFila sin huecos no cambia nada](capturas/tests/casos/test_motor_2048_test__02.png)

✅ 3. fusionarFila combina un par adyacente igual

![fusionarFila combina un par adyacente igual](capturas/tests/casos/test_motor_2048_test__03.png)

✅ 4. fusionarFila no fusiona tres iguales seguidos mas de una vez

![fusionarFila no fusiona tres iguales seguidos mas de una vez](capturas/tests/casos/test_motor_2048_test__04.png)

✅ 5. mover una fila hacia la izquierda compacta y fusiona correctamente

![mover una fila hacia la izquierda compacta y fusiona correctamente](capturas/tests/casos/test_motor_2048_test__05.png)

✅ 6. una fila ya en su posicion final reporta seMovio en falso

![una fila ya en su posicion final reporta seMovio en falso](capturas/tests/casos/test_motor_2048_test__06.png)

<!-- capturas-tests:fin -->
