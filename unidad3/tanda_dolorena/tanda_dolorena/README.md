# Tanda Dolorena

Sistema de ahorro rotativo vecinal, construido con TDD siguiendo el Manual TDD.

## Estructura

- `lib/logica/servicio_tanda.dart`: reglas de negocio (Dart puro, sin Flutter).
- `lib/modelos/`: entidades `Participante`, `Tanda`, `CierreRonda`.
- `lib/presentation/tanda_screen.dart`: interfaz animada.
- `test/servicio_tanda_test.dart`: pruebas de cada regla y una prueba de integración.

## Ejecutar

```bash
flutter pub get
flutter test
flutter run
```

## Correcciones respecto al manual

- `cerrarRondaYAvanzar()` ahora devuelve `tandaYaTermino` si la tanda ya terminó, en vez de fallar por índice fuera de rango.
- Las pruebas de ciclo completo usan un helper `_completarRonda` en lugar de un bucle que ignoraba su variable.
- La pantalla deshabilita el cierre y muestra "Tanda terminada" al final.

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

Cada imagen recorta la salida real de **ese caso** de la ejecución completa del archivo:
`flutter test <archivo> --reporter expanded` (o `node --test` para el proxy).
Se muestran todos los casos, uno por uno, incluidos los fallos.

### `test/servicio_tanda_test.dart`

✅ 12 casos en verde.

<details><summary>✅ 1. registrar una aportacion valida la agrega a la ronda actual</summary>

![registrar una aportacion valida la agrega a la ronda actual](capturas/tests/casos/test_servicio_tanda_test__01.png)

</details>

<details><summary>✅ 2. un participante no puede aportar dos veces en la misma ronda</summary>

![un participante no puede aportar dos veces en la misma ronda](capturas/tests/casos/test_servicio_tanda_test__02.png)

</details>

<details><summary>✅ 3. alguien que no pertenece a la tanda no puede aportar</summary>

![alguien que no pertenece a la tanda no puede aportar](capturas/tests/casos/test_servicio_tanda_test__03.png)

</details>

<details><summary>✅ 4. puedeCerrarRonda es falso si falta algun participante por aportar</summary>

![puedeCerrarRonda es falso si falta algun participante por aportar](capturas/tests/casos/test_servicio_tanda_test__04.png)

</details>

<details><summary>✅ 5. puedeCerrarRonda es verdadero cuando todos ya aportaron</summary>

![puedeCerrarRonda es verdadero cuando todos ya aportaron](capturas/tests/casos/test_servicio_tanda_test__05.png)

</details>

<details><summary>✅ 6. cerrar la ronda entrega el turno al beneficiario y avanza</summary>

![cerrar la ronda entrega el turno al beneficiario y avanza](capturas/tests/casos/test_servicio_tanda_test__06.png)

</details>

<details><summary>✅ 7. no se puede cerrar la ronda si algun participante no ha aportado</summary>

![no se puede cerrar la ronda si algun participante no ha aportado](capturas/tests/casos/test_servicio_tanda_test__07.png)

</details>

<details><summary>✅ 8. haTerminado es falso mientras queden turnos pendientes</summary>

![haTerminado es falso mientras queden turnos pendientes](capturas/tests/casos/test_servicio_tanda_test__08.png)

</details>

<details><summary>✅ 9. haTerminado es verdadero cuando todos ya recibieron su turno</summary>

![haTerminado es verdadero cuando todos ya recibieron su turno](capturas/tests/casos/test_servicio_tanda_test__09.png)

</details>

<details><summary>✅ 10. no se puede aportar una vez que la tanda ha terminado</summary>

![no se puede aportar una vez que la tanda ha terminado](capturas/tests/casos/test_servicio_tanda_test__10.png)

</details>

<details><summary>✅ 11. cerrar una tanda ya terminada devuelve tandaYaTermino sin romper</summary>

![cerrar una tanda ya terminada devuelve tandaYaTermino sin romper](capturas/tests/casos/test_servicio_tanda_test__11.png)

</details>

<details><summary>✅ 12. simulacion completa: 3 vecinas completan una tanda de principio a fin</summary>

![simulacion completa: 3 vecinas completan una tanda de principio a fin](capturas/tests/casos/test_servicio_tanda_test__12.png)

</details>

<!-- capturas-tests:fin -->
