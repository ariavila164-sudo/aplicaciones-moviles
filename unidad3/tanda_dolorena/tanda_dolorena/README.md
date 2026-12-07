# Tanda Dolorena

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

### `test/servicio_tanda_test.dart`

✅ 12 casos en verde.

✅ 1. registrar una aportacion valida la agrega a la ronda actual

![registrar una aportacion valida la agrega a la ronda actual](capturas/tests/casos/test_servicio_tanda_test__01.png)

✅ 2. un participante no puede aportar dos veces en la misma ronda

![un participante no puede aportar dos veces en la misma ronda](capturas/tests/casos/test_servicio_tanda_test__02.png)

✅ 3. alguien que no pertenece a la tanda no puede aportar

![alguien que no pertenece a la tanda no puede aportar](capturas/tests/casos/test_servicio_tanda_test__03.png)

✅ 4. puedeCerrarRonda es falso si falta algun participante por aportar

![puedeCerrarRonda es falso si falta algun participante por aportar](capturas/tests/casos/test_servicio_tanda_test__04.png)

✅ 5. puedeCerrarRonda es verdadero cuando todos ya aportaron

![puedeCerrarRonda es verdadero cuando todos ya aportaron](capturas/tests/casos/test_servicio_tanda_test__05.png)

✅ 6. cerrar la ronda entrega el turno al beneficiario y avanza

![cerrar la ronda entrega el turno al beneficiario y avanza](capturas/tests/casos/test_servicio_tanda_test__06.png)

✅ 7. no se puede cerrar la ronda si algun participante no ha aportado

![no se puede cerrar la ronda si algun participante no ha aportado](capturas/tests/casos/test_servicio_tanda_test__07.png)

✅ 8. haTerminado es falso mientras queden turnos pendientes

![haTerminado es falso mientras queden turnos pendientes](capturas/tests/casos/test_servicio_tanda_test__08.png)

✅ 9. haTerminado es verdadero cuando todos ya recibieron su turno

![haTerminado es verdadero cuando todos ya recibieron su turno](capturas/tests/casos/test_servicio_tanda_test__09.png)

✅ 10. no se puede aportar una vez que la tanda ha terminado

![no se puede aportar una vez que la tanda ha terminado](capturas/tests/casos/test_servicio_tanda_test__10.png)

✅ 11. cerrar una tanda ya terminada devuelve tandaYaTermino sin romper

![cerrar una tanda ya terminada devuelve tandaYaTermino sin romper](capturas/tests/casos/test_servicio_tanda_test__11.png)

✅ 12. simulacion completa: 3 vecinas completan una tanda de principio a fin

![simulacion completa: 3 vecinas completan una tanda de principio a fin](capturas/tests/casos/test_servicio_tanda_test__12.png)

<!-- capturas-tests:fin -->
