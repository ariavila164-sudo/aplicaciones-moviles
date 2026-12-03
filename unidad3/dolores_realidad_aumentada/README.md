# Dolores AR

App turística con realidad aumentada para visitar Dolores Hidalgo, desarrollada
paso a paso con TDD a partir del *Manual TDD de Realidad Aumentada*.

## Qué incluye

- **Dominio puro (Dart, sin Flutter):** Haversine, rumbo inicial, manejo del
  salto 359°/0°, campo de visión, motor de RA, catálogo y pasaporte turístico.
- **Contratos de datos:** `FuentePosicion` y `FuenteBrujula`, con
  implementaciones reales (GPS + brújula) y simuladas (modo demo).
- **Presentación:** ViewModel observable, fondo de cámara con degradado de
  respaldo, etiquetas de RA, panel de estado, detalle de lugares y pantalla de
  modelo 3D (`model_viewer_plus`).
- **Persistencia:** el pasaporte guarda solo los IDs de lugares visitados con
  `shared_preferences`; no se guardan coordenadas.
- **Privacidad:** pantalla de aviso dentro de la app y procesamiento local.
- **Recuperación de errores:** botones para reintentar y abrir los ajustes de
  ubicación o permisos.
- **Contenido local:** ícono propio y campana 3D en `assets/modelos/campana.glb`,
  sin depender de internet ni de licencias de terceros.
- **Seguridad:** permiso de ubicación solo en uso, aviso de seguridad física,
  mensajes de error sin detalles internos y modo demo sin GPS.

## Estructura

```
lib/
  dominio/       geo, lugar, catálogo, motor_ar, pasaporte, almacén, fuentes
  datos/         fuentes reales/simuladas, almacén de preferencias, ajustes
  presentacion/  viewmodel, cámara, pantalla AR, inicio, privacidad y modelo 3D
test/
  geo_test.dart, motor_ar_test.dart, pasaporte_test.dart,
  ar_viewmodel_test.dart, ayudas_geo.dart
tool/
  generar_icono.py      genera assets/icon/*.png
  generar_campana.py    genera assets/modelos/campana.glb
```

## Pruebas

```bash
flutter test
flutter analyze
```

Las **47 pruebas** cubren distancia, rumbo, ángulos, campo de visión, motor de
RA, sellos del pasaporte, persistencia, ViewModel, reintentos, suavizado de
brújula y manejo seguro de errores.

## Ejecutar

```bash
flutter pub get
flutter run
```

Para probar la RA completa usa un teléfono real (cámara + brújula). En el salón
de clases o en un emulador, entra a **Modo demo**: te teletransporta a la Plaza
Principal y el deslizador "Gira" simula la brújula.

## Regenerar recursos

```bash
python3 tool/generar_icono.py
python3 tool/generar_campana.py
dart run flutter_launcher_icons
```

El modelo 3D es una malla propia; para iPhone habría que exportar una versión
`.usdz` y pasarla con `iosSrc` en `PantallaModelo3D`.

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

Cada imagen recorta la salida real de **ese caso** de la ejecución completa del archivo:
`flutter test <archivo> --reporter expanded` (o `node --test` para el proxy).
Se muestran todos los casos, uno por uno, incluidos los fallos.

### `test/ar_viewmodel_test.dart`

✅ 9 casos en verde.

<details><summary>✅ 1. mientras falte el GPS o la brújula, está esperando</summary>

![mientras falte el GPS o la brújula, está esperando](capturas/tests/casos/test_ar_viewmodel_test__01.png)

</details>

<details><summary>✅ 2. con GPS y brújula calcula qué lugares se ven</summary>

![con GPS y brújula calcula qué lugares se ven](capturas/tests/casos/test_ar_viewmodel_test__02.png)

</details>

<details><summary>✅ 3. al girar la brújula se actualizan los visibles</summary>

![al girar la brújula se actualizan los visibles](capturas/tests/casos/test_ar_viewmodel_test__03.png)

</details>

<details><summary>✅ 4. la brújula se suaviza: un salto brusco no mueve todo de golpe</summary>

![la brújula se suaviza: un salto brusco no mueve todo de golpe](capturas/tests/casos/test_ar_viewmodel_test__04.png)

</details>

<details><summary>✅ 5. al acercarse a un lugar gana el sello una sola vez</summary>

![al acercarse a un lugar gana el sello una sola vez](capturas/tests/casos/test_ar_viewmodel_test__05.png)

</details>

<details><summary>✅ 6. un error de permiso se muestra con mensaje amable</summary>

![un error de permiso se muestra con mensaje amable](capturas/tests/casos/test_ar_viewmodel_test__06.png)

</details>

<details><summary>✅ 7. reintentar limpia el error y vuelve a escuchar las fuentes</summary>

![reintentar limpia el error y vuelve a escuchar las fuentes](capturas/tests/casos/test_ar_viewmodel_test__07.png)

</details>

<details><summary>✅ 8. un error desconocido NO filtra detalles internos</summary>

![un error desconocido NO filtra detalles internos](capturas/tests/casos/test_ar_viewmodel_test__08.png)

</details>

<details><summary>✅ 9. notifica a la pantalla cada vez que algo cambia</summary>

![notifica a la pantalla cada vez que algo cambia](capturas/tests/casos/test_ar_viewmodel_test__09.png)

</details>

### `test/geo_test.dart`

✅ 20 casos en verde.

<details><summary>✅ 1. distanciaMetros (Haversine) un grado de latitud mide unos 111.2 km</summary>

![distanciaMetros (Haversine) un grado de latitud mide unos 111.2 km](capturas/tests/casos/test_geo_test__01.png)

</details>

<details><summary>✅ 2. distanciaMetros (Haversine) el mismo punto está a 0 metros</summary>

![distanciaMetros (Haversine) el mismo punto está a 0 metros](capturas/tests/casos/test_geo_test__02.png)

</details>

<details><summary>✅ 3. distanciaMetros (Haversine) es simétrica: A→B = B→A</summary>

![distanciaMetros (Haversine) es simétrica: A→B = B→A](capturas/tests/casos/test_geo_test__03.png)

</details>

<details><summary>✅ 4. distanciaMetros (Haversine) un punto a 300 m norte y 400 m este está a 500 m (triángulo 3-4-5)</summary>

![distanciaMetros (Haversine) un punto a 300 m norte y 400 m este está a 500 m (triángulo 3-4-5)](capturas/tests/casos/test_geo_test__04.png)

</details>

<details><summary>✅ 5. rumboGrados norte = 0°</summary>

![rumboGrados norte = 0°](capturas/tests/casos/test_geo_test__05.png)

</details>

<details><summary>✅ 6. rumboGrados este = 90°</summary>

![rumboGrados este = 90°](capturas/tests/casos/test_geo_test__06.png)

</details>

<details><summary>✅ 7. rumboGrados sur = 180°</summary>

![rumboGrados sur = 180°](capturas/tests/casos/test_geo_test__07.png)

</details>

<details><summary>✅ 8. rumboGrados oeste = 270°</summary>

![rumboGrados oeste = 270°](capturas/tests/casos/test_geo_test__08.png)

</details>

<details><summary>✅ 9. rumboGrados noreste = 45°</summary>

![rumboGrados noreste = 45°](capturas/tests/casos/test_geo_test__09.png)

</details>

<details><summary>✅ 10. ángulos normalizar360 lleva todo a 0..360</summary>

![ángulos normalizar360 lleva todo a 0..360](capturas/tests/casos/test_geo_test__10.png)

</details>

<details><summary>✅ 11. ángulos diferenciaAngular toma el camino corto</summary>

![ángulos diferenciaAngular toma el camino corto](capturas/tests/casos/test_geo_test__11.png)

</details>

<details><summary>✅ 12. ángulos suavizarAngulo avanza una fracción hacia el nuevo valor</summary>

![ángulos suavizarAngulo avanza una fracción hacia el nuevo valor](capturas/tests/casos/test_geo_test__12.png)

</details>

<details><summary>✅ 13. ángulos suavizarAngulo cruza el 0° por el lado corto (350° → 10°)</summary>

![ángulos suavizarAngulo cruza el 0° por el lado corto (350° → 10°)](capturas/tests/casos/test_geo_test__13.png)

</details>

<details><summary>✅ 14. ángulos nombreCardinal</summary>

![ángulos nombreCardinal](capturas/tests/casos/test_geo_test__14.png)

</details>

<details><summary>✅ 15. posicionHorizontal (campo de visión 60°) justo al frente cae en el centro</summary>

![posicionHorizontal (campo de visión 60°) justo al frente cae en el centro](capturas/tests/casos/test_geo_test__15.png)

</details>

<details><summary>✅ 16. posicionHorizontal (campo de visión 60°) en el borde derecho</summary>

![posicionHorizontal (campo de visión 60°) en el borde derecho](capturas/tests/casos/test_geo_test__16.png)

</details>

<details><summary>✅ 17. posicionHorizontal (campo de visión 60°) en el borde izquierdo</summary>

![posicionHorizontal (campo de visión 60°) en el borde izquierdo](capturas/tests/casos/test_geo_test__17.png)

</details>

<details><summary>✅ 18. posicionHorizontal (campo de visión 60°) a medio camino</summary>

![posicionHorizontal (campo de visión 60°) a medio camino](capturas/tests/casos/test_geo_test__18.png)

</details>

<details><summary>✅ 19. posicionHorizontal (campo de visión 60°) fuera del campo de visión no se dibuja</summary>

![posicionHorizontal (campo de visión 60°) fuera del campo de visión no se dibuja](capturas/tests/casos/test_geo_test__19.png)

</details>

<details><summary>✅ 20. formatearDistancia metros y kilómetros</summary>

![formatearDistancia metros y kilómetros](capturas/tests/casos/test_geo_test__20.png)

</details>

### `test/motor_ar_test.dart`

✅ 9 casos en verde.

<details><summary>✅ 1. un lugar justo adelante aparece en el centro de la pantalla</summary>

![un lugar justo adelante aparece en el centro de la pantalla](capturas/tests/casos/test_motor_ar_test__01.png)

</details>

<details><summary>✅ 2. un lugar a 90° a la derecha NO aparece si miras al norte</summary>

![un lugar a 90° a la derecha NO aparece si miras al norte](capturas/tests/casos/test_motor_ar_test__02.png)

</details>

<details><summary>✅ 3. al girar hacia el este, ese lugar aparece en el centro</summary>

![al girar hacia el este, ese lugar aparece en el centro](capturas/tests/casos/test_motor_ar_test__03.png)

</details>

<details><summary>✅ 4. si giras un poco, el lugar se desplaza al lado contrario</summary>

![si giras un poco, el lugar se desplaza al lado contrario](capturas/tests/casos/test_motor_ar_test__04.png)

</details>

<details><summary>✅ 5. lugares más allá del radio máximo se descartan</summary>

![lugares más allá del radio máximo se descartan](capturas/tests/casos/test_motor_ar_test__05.png)

</details>

<details><summary>✅ 6. funciona al cruzar el 0°/360° (miras a 350° y el lugar está a 5°)</summary>

![funciona al cruzar el 0°/360° (miras a 350° y el lugar está a 5°)](capturas/tests/casos/test_motor_ar_test__06.png)

</details>

<details><summary>✅ 7. los lejanos van primero para dibujarse debajo de los cercanos</summary>

![los lejanos van primero para dibujarse debajo de los cercanos](capturas/tests/casos/test_motor_ar_test__07.png)

</details>

<details><summary>✅ 8. lo cercano se ve más grande que lo lejano</summary>

![lo cercano se ve más grande que lo lejano](capturas/tests/casos/test_motor_ar_test__08.png)

</details>

<details><summary>✅ 9. un campo de visión más ancho muestra más lugares</summary>

![un campo de visión más ancho muestra más lugares](capturas/tests/casos/test_motor_ar_test__09.png)

</details>

### `test/pasaporte_test.dart`

✅ 9 casos en verde.

<details><summary>✅ 1. lejos de un lugar no hay sello</summary>

![lejos de un lugar no hay sello](capturas/tests/casos/test_pasaporte_test__01.png)

</details>

<details><summary>✅ 2. a menos de 40 m se gana el sello</summary>

![a menos de 40 m se gana el sello](capturas/tests/casos/test_pasaporte_test__02.png)

</details>

<details><summary>✅ 3. exactamente a 40 m todavía cuenta</summary>

![exactamente a 40 m todavía cuenta](capturas/tests/casos/test_pasaporte_test__03.png)

</details>

<details><summary>✅ 4. el sello se gana una sola vez</summary>

![el sello se gana una sola vez](capturas/tests/casos/test_pasaporte_test__04.png)

</details>

<details><summary>✅ 5. progreso es la fracción de lugares visitados</summary>

![progreso es la fracción de lugares visitados](capturas/tests/casos/test_pasaporte_test__05.png)

</details>

<details><summary>✅ 6. persistencia cargar recupera los sellos guardados</summary>

![persistencia cargar recupera los sellos guardados](capturas/tests/casos/test_pasaporte_test__06.png)

</details>

<details><summary>✅ 7. persistencia al ganar un sello se guarda solo el id del lugar</summary>

![persistencia al ganar un sello se guarda solo el id del lugar](capturas/tests/casos/test_pasaporte_test__07.png)

</details>

<details><summary>✅ 8. persistencia los sellos sobreviven entre pasaportes</summary>

![persistencia los sellos sobreviven entre pasaportes](capturas/tests/casos/test_pasaporte_test__08.png)

</details>

<details><summary>✅ 9. persistencia si el almacén falla, el pasaporte sigue funcionando</summary>

![persistencia si el almacén falla, el pasaporte sigue funcionando](capturas/tests/casos/test_pasaporte_test__09.png)

</details>

<!-- capturas-tests:fin -->
