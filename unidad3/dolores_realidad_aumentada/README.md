# Dolores AR

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

### `test/ar_viewmodel_test.dart`

✅ 9 casos en verde.

✅ 1. mientras falte el GPS o la brújula, está esperando

![mientras falte el GPS o la brújula, está esperando](capturas/tests/casos/test_ar_viewmodel_test__01.png)

✅ 2. con GPS y brújula calcula qué lugares se ven

![con GPS y brújula calcula qué lugares se ven](capturas/tests/casos/test_ar_viewmodel_test__02.png)

✅ 3. al girar la brújula se actualizan los visibles

![al girar la brújula se actualizan los visibles](capturas/tests/casos/test_ar_viewmodel_test__03.png)

✅ 4. la brújula se suaviza: un salto brusco no mueve todo de golpe

![la brújula se suaviza: un salto brusco no mueve todo de golpe](capturas/tests/casos/test_ar_viewmodel_test__04.png)

✅ 5. al acercarse a un lugar gana el sello una sola vez

![al acercarse a un lugar gana el sello una sola vez](capturas/tests/casos/test_ar_viewmodel_test__05.png)

✅ 6. un error de permiso se muestra con mensaje amable

![un error de permiso se muestra con mensaje amable](capturas/tests/casos/test_ar_viewmodel_test__06.png)

✅ 7. reintentar limpia el error y vuelve a escuchar las fuentes

![reintentar limpia el error y vuelve a escuchar las fuentes](capturas/tests/casos/test_ar_viewmodel_test__07.png)

✅ 8. un error desconocido NO filtra detalles internos

![un error desconocido NO filtra detalles internos](capturas/tests/casos/test_ar_viewmodel_test__08.png)

✅ 9. notifica a la pantalla cada vez que algo cambia

![notifica a la pantalla cada vez que algo cambia](capturas/tests/casos/test_ar_viewmodel_test__09.png)

### `test/geo_test.dart`

✅ 20 casos en verde.

✅ 1. distanciaMetros (Haversine) un grado de latitud mide unos 111.2 km

![distanciaMetros (Haversine) un grado de latitud mide unos 111.2 km](capturas/tests/casos/test_geo_test__01.png)

✅ 2. distanciaMetros (Haversine) el mismo punto está a 0 metros

![distanciaMetros (Haversine) el mismo punto está a 0 metros](capturas/tests/casos/test_geo_test__02.png)

✅ 3. distanciaMetros (Haversine) es simétrica: A→B = B→A

![distanciaMetros (Haversine) es simétrica: A→B = B→A](capturas/tests/casos/test_geo_test__03.png)

✅ 4. distanciaMetros (Haversine) un punto a 300 m norte y 400 m este está a 500 m (triángulo 3-4-5)

![distanciaMetros (Haversine) un punto a 300 m norte y 400 m este está a 500 m (triángulo 3-4-5)](capturas/tests/casos/test_geo_test__04.png)

✅ 5. rumboGrados norte = 0°

![rumboGrados norte = 0°](capturas/tests/casos/test_geo_test__05.png)

✅ 6. rumboGrados este = 90°

![rumboGrados este = 90°](capturas/tests/casos/test_geo_test__06.png)

✅ 7. rumboGrados sur = 180°

![rumboGrados sur = 180°](capturas/tests/casos/test_geo_test__07.png)

✅ 8. rumboGrados oeste = 270°

![rumboGrados oeste = 270°](capturas/tests/casos/test_geo_test__08.png)

✅ 9. rumboGrados noreste = 45°

![rumboGrados noreste = 45°](capturas/tests/casos/test_geo_test__09.png)

✅ 10. ángulos normalizar360 lleva todo a 0..360

![ángulos normalizar360 lleva todo a 0..360](capturas/tests/casos/test_geo_test__10.png)

✅ 11. ángulos diferenciaAngular toma el camino corto

![ángulos diferenciaAngular toma el camino corto](capturas/tests/casos/test_geo_test__11.png)

✅ 12. ángulos suavizarAngulo avanza una fracción hacia el nuevo valor

![ángulos suavizarAngulo avanza una fracción hacia el nuevo valor](capturas/tests/casos/test_geo_test__12.png)

✅ 13. ángulos suavizarAngulo cruza el 0° por el lado corto (350° → 10°)

![ángulos suavizarAngulo cruza el 0° por el lado corto (350° → 10°)](capturas/tests/casos/test_geo_test__13.png)

✅ 14. ángulos nombreCardinal

![ángulos nombreCardinal](capturas/tests/casos/test_geo_test__14.png)

✅ 15. posicionHorizontal (campo de visión 60°) justo al frente cae en el centro

![posicionHorizontal (campo de visión 60°) justo al frente cae en el centro](capturas/tests/casos/test_geo_test__15.png)

✅ 16. posicionHorizontal (campo de visión 60°) en el borde derecho

![posicionHorizontal (campo de visión 60°) en el borde derecho](capturas/tests/casos/test_geo_test__16.png)

✅ 17. posicionHorizontal (campo de visión 60°) en el borde izquierdo

![posicionHorizontal (campo de visión 60°) en el borde izquierdo](capturas/tests/casos/test_geo_test__17.png)

✅ 18. posicionHorizontal (campo de visión 60°) a medio camino

![posicionHorizontal (campo de visión 60°) a medio camino](capturas/tests/casos/test_geo_test__18.png)

✅ 19. posicionHorizontal (campo de visión 60°) fuera del campo de visión no se dibuja

![posicionHorizontal (campo de visión 60°) fuera del campo de visión no se dibuja](capturas/tests/casos/test_geo_test__19.png)

✅ 20. formatearDistancia metros y kilómetros

![formatearDistancia metros y kilómetros](capturas/tests/casos/test_geo_test__20.png)

### `test/motor_ar_test.dart`

✅ 9 casos en verde.

✅ 1. un lugar justo adelante aparece en el centro de la pantalla

![un lugar justo adelante aparece en el centro de la pantalla](capturas/tests/casos/test_motor_ar_test__01.png)

✅ 2. un lugar a 90° a la derecha NO aparece si miras al norte

![un lugar a 90° a la derecha NO aparece si miras al norte](capturas/tests/casos/test_motor_ar_test__02.png)

✅ 3. al girar hacia el este, ese lugar aparece en el centro

![al girar hacia el este, ese lugar aparece en el centro](capturas/tests/casos/test_motor_ar_test__03.png)

✅ 4. si giras un poco, el lugar se desplaza al lado contrario

![si giras un poco, el lugar se desplaza al lado contrario](capturas/tests/casos/test_motor_ar_test__04.png)

✅ 5. lugares más allá del radio máximo se descartan

![lugares más allá del radio máximo se descartan](capturas/tests/casos/test_motor_ar_test__05.png)

✅ 6. funciona al cruzar el 0°/360° (miras a 350° y el lugar está a 5°)

![funciona al cruzar el 0°/360° (miras a 350° y el lugar está a 5°)](capturas/tests/casos/test_motor_ar_test__06.png)

✅ 7. los lejanos van primero para dibujarse debajo de los cercanos

![los lejanos van primero para dibujarse debajo de los cercanos](capturas/tests/casos/test_motor_ar_test__07.png)

✅ 8. lo cercano se ve más grande que lo lejano

![lo cercano se ve más grande que lo lejano](capturas/tests/casos/test_motor_ar_test__08.png)

✅ 9. un campo de visión más ancho muestra más lugares

![un campo de visión más ancho muestra más lugares](capturas/tests/casos/test_motor_ar_test__09.png)

### `test/pasaporte_test.dart`

✅ 9 casos en verde.

✅ 1. lejos de un lugar no hay sello

![lejos de un lugar no hay sello](capturas/tests/casos/test_pasaporte_test__01.png)

✅ 2. a menos de 40 m se gana el sello

![a menos de 40 m se gana el sello](capturas/tests/casos/test_pasaporte_test__02.png)

✅ 3. exactamente a 40 m todavía cuenta

![exactamente a 40 m todavía cuenta](capturas/tests/casos/test_pasaporte_test__03.png)

✅ 4. el sello se gana una sola vez

![el sello se gana una sola vez](capturas/tests/casos/test_pasaporte_test__04.png)

✅ 5. progreso es la fracción de lugares visitados

![progreso es la fracción de lugares visitados](capturas/tests/casos/test_pasaporte_test__05.png)

✅ 6. persistencia cargar recupera los sellos guardados

![persistencia cargar recupera los sellos guardados](capturas/tests/casos/test_pasaporte_test__06.png)

✅ 7. persistencia al ganar un sello se guarda solo el id del lugar

![persistencia al ganar un sello se guarda solo el id del lugar](capturas/tests/casos/test_pasaporte_test__07.png)

✅ 8. persistencia los sellos sobreviven entre pasaportes

![persistencia los sellos sobreviven entre pasaportes](capturas/tests/casos/test_pasaporte_test__08.png)

✅ 9. persistencia si el almacén falla, el pasaporte sigue funcionando

![persistencia si el almacén falla, el pasaporte sigue funcionando](capturas/tests/casos/test_pasaporte_test__09.png)

<!-- capturas-tests:fin -->
