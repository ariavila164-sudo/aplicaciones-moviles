# guajolote_hambriento

A new Flutter project.

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

Cada imagen recorta la salida real de **ese caso** de la ejecución completa del archivo:
`flutter test <archivo> --reporter expanded` (o `node --test` para el proxy).
Se muestran todos los casos, uno por uno, incluidos los fallos.

### `test/mascota_test.dart`

✅ 16 casos en verde.

<details><summary>✅ 1. saciedad empieza en 100 y baja 10 puntos por hora</summary>

![saciedad empieza en 100 y baja 10 puntos por hora](capturas/tests/casos/test_mascota_test__01.png)

</details>

<details><summary>✅ 2. saciedad nunca baja de 0</summary>

![saciedad nunca baja de 0](capturas/tests/casos/test_mascota_test__02.png)

</details>

<details><summary>✅ 3. saciedad antes del punto de partida devuelve la base (sin valores raros)</summary>

![saciedad antes del punto de partida devuelve la base (sin valores raros)](capturas/tests/casos/test_mascota_test__03.png)

</details>

<details><summary>✅ 4. humor (pruebas de frontera) feliz mientras la saciedad sea mayor a 40</summary>

![humor (pruebas de frontera) feliz mientras la saciedad sea mayor a 40](capturas/tests/casos/test_mascota_test__04.png)

</details>

<details><summary>✅ 5. humor (pruebas de frontera) hambriento justo en 40</summary>

![humor (pruebas de frontera) hambriento justo en 40](capturas/tests/casos/test_mascota_test__05.png)

</details>

<details><summary>✅ 6. humor (pruebas de frontera) hambriento hasta pasar 15</summary>

![humor (pruebas de frontera) hambriento hasta pasar 15](capturas/tests/casos/test_mascota_test__06.png)

</details>

<details><summary>✅ 7. humor (pruebas de frontera) famélico justo en 15</summary>

![humor (pruebas de frontera) famélico justo en 15](capturas/tests/casos/test_mascota_test__07.png)

</details>

<details><summary>✅ 8. predicción: ¿cuándo tendrá hambre? llega a 40 a las 6 horas y a 15 a las 8.5 horas</summary>

![predicción: ¿cuándo tendrá hambre? llega a 40 a las 6 horas y a 15 a las 8.5 horas](capturas/tests/casos/test_mascota_test__08.png)

</details>

<details><summary>✅ 9. predicción: ¿cuándo tendrá hambre? si ya estaba por debajo, devuelve el punto de partida</summary>

![predicción: ¿cuándo tendrá hambre? si ya estaba por debajo, devuelve el punto de partida](capturas/tests/casos/test_mascota_test__09.png)

</details>

<details><summary>✅ 10. predicción: ¿cuándo tendrá hambre? la predicción coincide con el cálculo de saciedad</summary>

![predicción: ¿cuándo tendrá hambre? la predicción coincide con el cálculo de saciedad](capturas/tests/casos/test_mascota_test__10.png)

</details>

<details><summary>✅ 11. alimentar suma una porción (35) a lo que tenga en ese momento</summary>

![alimentar suma una porción (35) a lo que tenga en ese momento](capturas/tests/casos/test_mascota_test__11.png)

</details>

<details><summary>✅ 12. alimentar no pasa de 100</summary>

![alimentar no pasa de 100](capturas/tests/casos/test_mascota_test__12.png)

</details>

<details><summary>✅ 13. alimentar con 90 o más ya no quiere comer</summary>

![alimentar con 90 o más ya no quiere comer](capturas/tests/casos/test_mascota_test__13.png)

</details>

<details><summary>✅ 14. cambiar el ritmo no produce saltos en la saciedad</summary>

![cambiar el ritmo no produce saltos en la saciedad](capturas/tests/casos/test_mascota_test__14.png)

</details>

<details><summary>✅ 15. guardar y leer (JSON) ida y vuelta conserva todo</summary>

![guardar y leer (JSON) ida y vuelta conserva todo](capturas/tests/casos/test_mascota_test__15.png)

</details>

<details><summary>✅ 16. guardar y leer (JSON) datos dañados o raros devuelven null, no truenan</summary>

![guardar y leer (JSON) datos dañados o raros devuelven null, no truenan](capturas/tests/casos/test_mascota_test__16.png)

</details>

### `test/pantalla_test.dart`

✅ 3 casos en verde.

<details><summary>✅ 1. muestra al ajolote feliz y el botón para activar avisos</summary>

![muestra al ajolote feliz y el botón para activar avisos](capturas/tests/casos/test_pantalla_test__01.png)

</details>

<details><summary>✅ 2. con hambre, dar de comer sube la saciedad</summary>

![con hambre, dar de comer sube la saciedad](capturas/tests/casos/test_pantalla_test__02.png)

</details>

<details><summary>✅ 3. el permiso se pide solo tras explicar y aceptar en el diálogo</summary>

![el permiso se pide solo tras explicar y aceptar en el diálogo](capturas/tests/casos/test_pantalla_test__03.png)

</details>

### `test/permiso_test.dart`

✅ 6 casos en verde.

<details><summary>✅ 1. al inicio nunca hemos preguntado</summary>

![al inicio nunca hemos preguntado](capturas/tests/casos/test_permiso_test__01.png)

</details>

<details><summary>✅ 2. el usuario acepta: queda concedido</summary>

![el usuario acepta: queda concedido](capturas/tests/casos/test_permiso_test__02.png)

</details>

<details><summary>✅ 3. si ya estaba concedido, no vuelve a preguntar</summary>

![si ya estaba concedido, no vuelve a preguntar](capturas/tests/casos/test_permiso_test__03.png)

</details>

<details><summary>✅ 4. el usuario dice que no: NO insistimos, lo guiamos a Ajustes</summary>

![el usuario dice que no: NO insistimos, lo guiamos a Ajustes](capturas/tests/casos/test_permiso_test__04.png)

</details>

<details><summary>✅ 5. si luego lo activa en Ajustes, volvemos a verlo concedido</summary>

![si luego lo activa en Ajustes, volvemos a verlo concedido](capturas/tests/casos/test_permiso_test__05.png)

</details>

<details><summary>✅ 6. abrirAjustes delega en el puerto</summary>

![abrirAjustes delega en el puerto](capturas/tests/casos/test_permiso_test__06.png)

</details>

### `test/planificador_test.dart`

✅ 13 casos en verde.

<details><summary>✅ 1. día normal: hambre 16:00, sorpresa 18:00, crítico 18:30 y sorpresas de los días siguientes</summary>

![día normal: hambre 16:00, sorpresa 18:00, crítico 18:30 y sorpresas de los días siguientes](capturas/tests/casos/test_planificador_test__01.png)

</details>

<details><summary>✅ 2. cada notificación lleva su payload y textos con el nombre</summary>

![cada notificación lleva su payload y textos con el nombre](capturas/tests/casos/test_planificador_test__02.png)

</details>

<details><summary>✅ 3. horas de silencio el aviso crítico de las 23:30 se pospone a las 8:00 del día siguiente</summary>

![horas de silencio el aviso crítico de las 23:30 se pospone a las 8:00 del día siguiente](capturas/tests/casos/test_planificador_test__03.png)

</details>

<details><summary>✅ 4. horas de silencio si hambre y crítico caerían juntos al terminar el silencio, solo queda el crítico</summary>

![horas de silencio si hambre y crítico caerían juntos al terminar el silencio, solo queda el crítico](capturas/tests/casos/test_planificador_test__04.png)

</details>

<details><summary>✅ 5. horas de silencio ninguna notificación cae en horas de silencio</summary>

![horas de silencio ninguna notificación cae en horas de silencio](capturas/tests/casos/test_planificador_test__05.png)

</details>

<details><summary>✅ 6. no avisar de lo que ya pasó si ya tiene hambre, solo se programa el crítico</summary>

![no avisar de lo que ya pasó si ya tiene hambre, solo se programa el crítico](capturas/tests/casos/test_planificador_test__06.png)

</details>

<details><summary>✅ 7. no avisar de lo que ya pasó si ya es famélico, no se programa nada de hambre</summary>

![no avisar de lo que ya pasó si ya es famélico, no se programa nada de hambre](capturas/tests/casos/test_planificador_test__07.png)

</details>

<details><summary>✅ 8. no avisar de lo que ya pasó pasadas las 18:00, la primera sorpresa es mañana</summary>

![no avisar de lo que ya pasó pasadas las 18:00, la primera sorpresa es mañana](capturas/tests/casos/test_planificador_test__08.png)

</details>

<details><summary>✅ 9. categorías apagadas por el usuario sin hambre: solo sorpresas</summary>

![categorías apagadas por el usuario sin hambre: solo sorpresas](capturas/tests/casos/test_planificador_test__09.png)

</details>

<details><summary>✅ 10. categorías apagadas por el usuario sin sorpresas: solo hambre</summary>

![categorías apagadas por el usuario sin sorpresas: solo hambre](capturas/tests/casos/test_planificador_test__10.png)

</details>

<details><summary>✅ 11. categorías apagadas por el usuario todo apagado: lista vacía</summary>

![categorías apagadas por el usuario todo apagado: lista vacía](capturas/tests/casos/test_planificador_test__11.png)

</details>

<details><summary>✅ 12. tope diario: con máximo 2, se sacrifica la sorpresa (la menos importante)</summary>

![tope diario: con máximo 2, se sacrifica la sorpresa (la menos importante)](capturas/tests/casos/test_planificador_test__12.png)

</details>

<details><summary>✅ 13. los ids son únicos (así programar reemplaza en vez de duplicar)</summary>

![los ids son únicos (así programar reemplaza en vez de duplicar)](capturas/tests/casos/test_planificador_test__13.png)

</details>

### `test/politica_payload_test.dart`

✅ 12 casos en verde.

<details><summary>✅ 1. horas de silencio (cruzan la medianoche) de 22 a 7:59 hay silencio</summary>

![horas de silencio (cruzan la medianoche) de 22 a 7:59 hay silencio](capturas/tests/casos/test_politica_payload_test__01.png)

</details>

<details><summary>✅ 2. horas de silencio (cruzan la medianoche) de 8 a 21:59 no</summary>

![horas de silencio (cruzan la medianoche) de 8 a 21:59 no](capturas/tests/casos/test_politica_payload_test__02.png)

</details>

<details><summary>✅ 3. horas de silencio (cruzan la medianoche) justo a las 22:00 empieza y justo a las 8:00 termina</summary>

![horas de silencio (cruzan la medianoche) justo a las 22:00 empieza y justo a las 8:00 termina](capturas/tests/casos/test_politica_payload_test__03.png)

</details>

<details><summary>✅ 4. horas de silencio (cruzan la medianoche) si desde == hasta, no hay silencio</summary>

![horas de silencio (cruzan la medianoche) si desde == hasta, no hay silencio](capturas/tests/casos/test_politica_payload_test__04.png)

</details>

<details><summary>✅ 5. horas de silencio (cruzan la medianoche) también funciona un silencio dentro del mismo día (13 a 15)</summary>

![horas de silencio (cruzan la medianoche) también funciona un silencio dentro del mismo día (13 a 15)](capturas/tests/casos/test_politica_payload_test__05.png)

</details>

<details><summary>✅ 6. ajustar: mover al final del silencio de día no cambia nada</summary>

![ajustar: mover al final del silencio de día no cambia nada](capturas/tests/casos/test_politica_payload_test__06.png)

</details>

<details><summary>✅ 7. ajustar: mover al final del silencio a las 23:00 pasa a las 8:00 del día siguiente</summary>

![ajustar: mover al final del silencio a las 23:00 pasa a las 8:00 del día siguiente](capturas/tests/casos/test_politica_payload_test__07.png)

</details>

<details><summary>✅ 8. ajustar: mover al final del silencio a las 03:00 pasa a las 8:00 del MISMO día</summary>

![ajustar: mover al final del silencio a las 03:00 pasa a las 8:00 del MISMO día](capturas/tests/casos/test_politica_payload_test__08.png)

</details>

<details><summary>✅ 9. ajustar: mover al final del silencio fin de mes: el 30 a las 23:00 pasa al 1 del mes siguiente</summary>

![ajustar: mover al final del silencio fin de mes: el 30 a las 23:00 pasa al 1 del mes siguiente](capturas/tests/casos/test_politica_payload_test__09.png)

</details>

<details><summary>✅ 10. payload ida y vuelta</summary>

![payload ida y vuelta](capturas/tests/casos/test_politica_payload_test__10.png)

</details>

<details><summary>✅ 11. payload formato versionado</summary>

![payload formato versionado](capturas/tests/casos/test_politica_payload_test__11.png)

</details>

<details><summary>✅ 12. payload basura, versión desconocida o vacío caen en inicio (nunca truena)</summary>

![payload basura, versión desconocida o vacío caen en inicio (nunca truena)](capturas/tests/casos/test_politica_payload_test__12.png)

</details>

### `test/servicio_test.dart`

✅ 14 casos en verde.

<details><summary>✅ 1. la primera vez crea al ajolote y lo guarda; la segunda lo recupera</summary>

![la primera vez crea al ajolote y lo guarda; la segunda lo recupera](capturas/tests/casos/test_servicio_test__01.png)

</details>

<details><summary>✅ 2. sincronizar en segundo plano programa hambre, crítico y 3 sorpresas</summary>

![sincronizar en segundo plano programa hambre, crítico y 3 sorpresas](capturas/tests/casos/test_servicio_test__02.png)

</details>

<details><summary>✅ 3. sincronizar sin permiso no se programa NADA y se limpia lo anterior</summary>

![sincronizar sin permiso no se programa NADA y se limpia lo anterior](capturas/tests/casos/test_servicio_test__03.png)

</details>

<details><summary>✅ 4. sincronizar es idempotente: sincronizar dos veces deja lo mismo (sin duplicados)</summary>

![sincronizar es idempotente: sincronizar dos veces deja lo mismo (sin duplicados)](capturas/tests/casos/test_servicio_test__04.png)

</details>

<details><summary>✅ 5. alimentar reemplaza el aviso viejo (nada de notificaciones obsoletas) tras comer a las 15:00, el hambre se reprograma a las 19:30 y el crítico a las 8:00</summary>

![alimentar reemplaza el aviso viejo (nada de notificaciones obsoletas) tras comer a las 15:00, el hambre se reprograma a las 19:30 y el crítico a las 8:00](capturas/tests/casos/test_servicio_test__05.png)

</details>

<details><summary>✅ 6. primer plano / segundo plano mirando la app NO se programa hambre, pero sí las sorpresas</summary>

![primer plano / segundo plano mirando la app NO se programa hambre, pero sí las sorpresas](capturas/tests/casos/test_servicio_test__06.png)

</details>

<details><summary>✅ 7. primer plano / segundo plano al salir de la app vuelve a programar el hambre</summary>

![primer plano / segundo plano al salir de la app vuelve a programar el hambre](capturas/tests/casos/test_servicio_test__07.png)

</details>

<details><summary>✅ 8. preferencias del usuario apagar "hambre" quita 1 y 2, y se recuerda</summary>

![preferencias del usuario apagar "hambre" quita 1 y 2, y se recuerda](capturas/tests/casos/test_servicio_test__08.png)

</details>

<details><summary>✅ 9. preferencias del usuario apagar "sorpresas" deja solo hambre</summary>

![preferencias del usuario apagar "sorpresas" deja solo hambre](capturas/tests/casos/test_servicio_test__09.png)

</details>

<details><summary>✅ 10. modo clase (tiempo acelerado) con ritmo 600, hambre a los 6 min y crítico a los 8.5 min; ambos se conservan</summary>

![modo clase (tiempo acelerado) con ritmo 600, hambre a los 6 min y crítico a los 8.5 min; ambos se conservan](capturas/tests/casos/test_servicio_test__10.png)

</details>

<details><summary>✅ 11. toques en notificaciones arranque desde cerrada: el payload decide la pantalla</summary>

![toques en notificaciones arranque desde cerrada: el payload decide la pantalla](capturas/tests/casos/test_servicio_test__11.png)

</details>

<details><summary>✅ 12. toques en notificaciones sin notificación de arranque, abre en inicio</summary>

![toques en notificaciones sin notificación de arranque, abre en inicio](capturas/tests/casos/test_servicio_test__12.png)

</details>

<details><summary>✅ 13. toques en notificaciones payload corrupto, abre en inicio</summary>

![toques en notificaciones payload corrupto, abre en inicio](capturas/tests/casos/test_servicio_test__13.png)

</details>

<details><summary>✅ 14. probarAhora muestra una notificación inmediata</summary>

![probarAhora muestra una notificación inmediata](capturas/tests/casos/test_servicio_test__14.png)

</details>

### `test/vm_test.dart`

✅ 10 casos en verde.

<details><summary>✅ 1. al iniciar NO pide permiso (se pide en contexto, no al arrancar)</summary>

![al iniciar NO pide permiso (se pide en contexto, no al arrancar)](capturas/tests/casos/test_vm_test__01.png)

</details>

<details><summary>✅ 2. activarAvisos pide permiso y, si lo dan, programa avisos</summary>

![activarAvisos pide permiso y, si lo dan, programa avisos](capturas/tests/casos/test_vm_test__02.png)

</details>

<details><summary>✅ 3. si el usuario rechaza, no se programa nada y la siguiente vez lo mandamos a Ajustes</summary>

![si el usuario rechaza, no se programa nada y la siguiente vez lo mandamos a Ajustes](capturas/tests/casos/test_vm_test__03.png)

</details>

<details><summary>✅ 4. alimentar con la panza llena avisa con cariño, sin tronar</summary>

![alimentar con la panza llena avisa con cariño, sin tronar](capturas/tests/casos/test_vm_test__04.png)

</details>

<details><summary>✅ 5. alimentar con hambre sube la saciedad</summary>

![alimentar con hambre sube la saciedad](capturas/tests/casos/test_vm_test__05.png)

</details>

<details><summary>✅ 6. toques en notificaciones tocar un aviso de hambre resalta el botón de alimentar</summary>

![toques en notificaciones tocar un aviso de hambre resalta el botón de alimentar](capturas/tests/casos/test_vm_test__06.png)

</details>

<details><summary>✅ 7. toques en notificaciones el botón "Dar de comer" de la notificación alimenta de una vez</summary>

![toques en notificaciones el botón "Dar de comer" de la notificación alimenta de una vez](capturas/tests/casos/test_vm_test__07.png)

</details>

<details><summary>✅ 8. toques en notificaciones arrancar desde la notificación alimentarYa también alimenta</summary>

![toques en notificaciones arrancar desde la notificación alimentarYa también alimenta](capturas/tests/casos/test_vm_test__08.png)

</details>

<details><summary>✅ 9. ciclo de vida: al pausar se programa el hambre; al volver, se quita</summary>

![ciclo de vida: al pausar se programa el hambre; al volver, se quita](capturas/tests/casos/test_vm_test__09.png)

</details>

<details><summary>✅ 10. apagar una categoría desde la VM se refleja en lo programado</summary>

![apagar una categoría desde la VM se refleja en lo programado](capturas/tests/casos/test_vm_test__10.png)

</details>

<!-- capturas-tests:fin -->
