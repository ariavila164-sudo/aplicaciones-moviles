# guajolote_hambriento

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

### `test/mascota_test.dart`

✅ 16 casos en verde.

✅ 1. saciedad empieza en 100 y baja 10 puntos por hora

![saciedad empieza en 100 y baja 10 puntos por hora](capturas/tests/casos/test_mascota_test__01.png)

✅ 2. saciedad nunca baja de 0

![saciedad nunca baja de 0](capturas/tests/casos/test_mascota_test__02.png)

✅ 3. saciedad antes del punto de partida devuelve la base (sin valores raros)

![saciedad antes del punto de partida devuelve la base (sin valores raros)](capturas/tests/casos/test_mascota_test__03.png)

✅ 4. humor (pruebas de frontera) feliz mientras la saciedad sea mayor a 40

![humor (pruebas de frontera) feliz mientras la saciedad sea mayor a 40](capturas/tests/casos/test_mascota_test__04.png)

✅ 5. humor (pruebas de frontera) hambriento justo en 40

![humor (pruebas de frontera) hambriento justo en 40](capturas/tests/casos/test_mascota_test__05.png)

✅ 6. humor (pruebas de frontera) hambriento hasta pasar 15

![humor (pruebas de frontera) hambriento hasta pasar 15](capturas/tests/casos/test_mascota_test__06.png)

✅ 7. humor (pruebas de frontera) famélico justo en 15

![humor (pruebas de frontera) famélico justo en 15](capturas/tests/casos/test_mascota_test__07.png)

✅ 8. predicción: ¿cuándo tendrá hambre? llega a 40 a las 6 horas y a 15 a las 8.5 horas

![predicción: ¿cuándo tendrá hambre? llega a 40 a las 6 horas y a 15 a las 8.5 horas](capturas/tests/casos/test_mascota_test__08.png)

✅ 9. predicción: ¿cuándo tendrá hambre? si ya estaba por debajo, devuelve el punto de partida

![predicción: ¿cuándo tendrá hambre? si ya estaba por debajo, devuelve el punto de partida](capturas/tests/casos/test_mascota_test__09.png)

✅ 10. predicción: ¿cuándo tendrá hambre? la predicción coincide con el cálculo de saciedad

![predicción: ¿cuándo tendrá hambre? la predicción coincide con el cálculo de saciedad](capturas/tests/casos/test_mascota_test__10.png)

✅ 11. alimentar suma una porción (35) a lo que tenga en ese momento

![alimentar suma una porción (35) a lo que tenga en ese momento](capturas/tests/casos/test_mascota_test__11.png)

✅ 12. alimentar no pasa de 100

![alimentar no pasa de 100](capturas/tests/casos/test_mascota_test__12.png)

✅ 13. alimentar con 90 o más ya no quiere comer

![alimentar con 90 o más ya no quiere comer](capturas/tests/casos/test_mascota_test__13.png)

✅ 14. cambiar el ritmo no produce saltos en la saciedad

![cambiar el ritmo no produce saltos en la saciedad](capturas/tests/casos/test_mascota_test__14.png)

✅ 15. guardar y leer (JSON) ida y vuelta conserva todo

![guardar y leer (JSON) ida y vuelta conserva todo](capturas/tests/casos/test_mascota_test__15.png)

✅ 16. guardar y leer (JSON) datos dañados o raros devuelven null, no truenan

![guardar y leer (JSON) datos dañados o raros devuelven null, no truenan](capturas/tests/casos/test_mascota_test__16.png)

### `test/pantalla_test.dart`

✅ 3 casos en verde.

✅ 1. muestra al ajolote feliz y el botón para activar avisos

![muestra al ajolote feliz y el botón para activar avisos](capturas/tests/casos/test_pantalla_test__01.png)

✅ 2. con hambre, dar de comer sube la saciedad

![con hambre, dar de comer sube la saciedad](capturas/tests/casos/test_pantalla_test__02.png)

✅ 3. el permiso se pide solo tras explicar y aceptar en el diálogo

![el permiso se pide solo tras explicar y aceptar en el diálogo](capturas/tests/casos/test_pantalla_test__03.png)

### `test/permiso_test.dart`

✅ 6 casos en verde.

✅ 1. al inicio nunca hemos preguntado

![al inicio nunca hemos preguntado](capturas/tests/casos/test_permiso_test__01.png)

✅ 2. el usuario acepta: queda concedido

![el usuario acepta: queda concedido](capturas/tests/casos/test_permiso_test__02.png)

✅ 3. si ya estaba concedido, no vuelve a preguntar

![si ya estaba concedido, no vuelve a preguntar](capturas/tests/casos/test_permiso_test__03.png)

✅ 4. el usuario dice que no: NO insistimos, lo guiamos a Ajustes

![el usuario dice que no: NO insistimos, lo guiamos a Ajustes](capturas/tests/casos/test_permiso_test__04.png)

✅ 5. si luego lo activa en Ajustes, volvemos a verlo concedido

![si luego lo activa en Ajustes, volvemos a verlo concedido](capturas/tests/casos/test_permiso_test__05.png)

✅ 6. abrirAjustes delega en el puerto

![abrirAjustes delega en el puerto](capturas/tests/casos/test_permiso_test__06.png)

### `test/planificador_test.dart`

✅ 13 casos en verde.

✅ 1. día normal: hambre 16:00, sorpresa 18:00, crítico 18:30 y sorpresas de los días siguientes

![día normal: hambre 16:00, sorpresa 18:00, crítico 18:30 y sorpresas de los días siguientes](capturas/tests/casos/test_planificador_test__01.png)

✅ 2. cada notificación lleva su payload y textos con el nombre

![cada notificación lleva su payload y textos con el nombre](capturas/tests/casos/test_planificador_test__02.png)

✅ 3. horas de silencio el aviso crítico de las 23:30 se pospone a las 8:00 del día siguiente

![horas de silencio el aviso crítico de las 23:30 se pospone a las 8:00 del día siguiente](capturas/tests/casos/test_planificador_test__03.png)

✅ 4. horas de silencio si hambre y crítico caerían juntos al terminar el silencio, solo queda el crítico

![horas de silencio si hambre y crítico caerían juntos al terminar el silencio, solo queda el crítico](capturas/tests/casos/test_planificador_test__04.png)

✅ 5. horas de silencio ninguna notificación cae en horas de silencio

![horas de silencio ninguna notificación cae en horas de silencio](capturas/tests/casos/test_planificador_test__05.png)

✅ 6. no avisar de lo que ya pasó si ya tiene hambre, solo se programa el crítico

![no avisar de lo que ya pasó si ya tiene hambre, solo se programa el crítico](capturas/tests/casos/test_planificador_test__06.png)

✅ 7. no avisar de lo que ya pasó si ya es famélico, no se programa nada de hambre

![no avisar de lo que ya pasó si ya es famélico, no se programa nada de hambre](capturas/tests/casos/test_planificador_test__07.png)

✅ 8. no avisar de lo que ya pasó pasadas las 18:00, la primera sorpresa es mañana

![no avisar de lo que ya pasó pasadas las 18:00, la primera sorpresa es mañana](capturas/tests/casos/test_planificador_test__08.png)

✅ 9. categorías apagadas por el usuario sin hambre: solo sorpresas

![categorías apagadas por el usuario sin hambre: solo sorpresas](capturas/tests/casos/test_planificador_test__09.png)

✅ 10. categorías apagadas por el usuario sin sorpresas: solo hambre

![categorías apagadas por el usuario sin sorpresas: solo hambre](capturas/tests/casos/test_planificador_test__10.png)

✅ 11. categorías apagadas por el usuario todo apagado: lista vacía

![categorías apagadas por el usuario todo apagado: lista vacía](capturas/tests/casos/test_planificador_test__11.png)

✅ 12. tope diario: con máximo 2, se sacrifica la sorpresa (la menos importante)

![tope diario: con máximo 2, se sacrifica la sorpresa (la menos importante)](capturas/tests/casos/test_planificador_test__12.png)

✅ 13. los ids son únicos (así programar reemplaza en vez de duplicar)

![los ids son únicos (así programar reemplaza en vez de duplicar)](capturas/tests/casos/test_planificador_test__13.png)

### `test/politica_payload_test.dart`

✅ 12 casos en verde.

✅ 1. horas de silencio (cruzan la medianoche) de 22 a 7:59 hay silencio

![horas de silencio (cruzan la medianoche) de 22 a 7:59 hay silencio](capturas/tests/casos/test_politica_payload_test__01.png)

✅ 2. horas de silencio (cruzan la medianoche) de 8 a 21:59 no

![horas de silencio (cruzan la medianoche) de 8 a 21:59 no](capturas/tests/casos/test_politica_payload_test__02.png)

✅ 3. horas de silencio (cruzan la medianoche) justo a las 22:00 empieza y justo a las 8:00 termina

![horas de silencio (cruzan la medianoche) justo a las 22:00 empieza y justo a las 8:00 termina](capturas/tests/casos/test_politica_payload_test__03.png)

✅ 4. horas de silencio (cruzan la medianoche) si desde == hasta, no hay silencio

![horas de silencio (cruzan la medianoche) si desde == hasta, no hay silencio](capturas/tests/casos/test_politica_payload_test__04.png)

✅ 5. horas de silencio (cruzan la medianoche) también funciona un silencio dentro del mismo día (13 a 15)

![horas de silencio (cruzan la medianoche) también funciona un silencio dentro del mismo día (13 a 15)](capturas/tests/casos/test_politica_payload_test__05.png)

✅ 6. ajustar: mover al final del silencio de día no cambia nada

![ajustar: mover al final del silencio de día no cambia nada](capturas/tests/casos/test_politica_payload_test__06.png)

✅ 7. ajustar: mover al final del silencio a las 23:00 pasa a las 8:00 del día siguiente

![ajustar: mover al final del silencio a las 23:00 pasa a las 8:00 del día siguiente](capturas/tests/casos/test_politica_payload_test__07.png)

✅ 8. ajustar: mover al final del silencio a las 03:00 pasa a las 8:00 del MISMO día

![ajustar: mover al final del silencio a las 03:00 pasa a las 8:00 del MISMO día](capturas/tests/casos/test_politica_payload_test__08.png)

✅ 9. ajustar: mover al final del silencio fin de mes: el 30 a las 23:00 pasa al 1 del mes siguiente

![ajustar: mover al final del silencio fin de mes: el 30 a las 23:00 pasa al 1 del mes siguiente](capturas/tests/casos/test_politica_payload_test__09.png)

✅ 10. payload ida y vuelta

![payload ida y vuelta](capturas/tests/casos/test_politica_payload_test__10.png)

✅ 11. payload formato versionado

![payload formato versionado](capturas/tests/casos/test_politica_payload_test__11.png)

✅ 12. payload basura, versión desconocida o vacío caen en inicio (nunca truena)

![payload basura, versión desconocida o vacío caen en inicio (nunca truena)](capturas/tests/casos/test_politica_payload_test__12.png)

### `test/servicio_test.dart`

✅ 14 casos en verde.

✅ 1. la primera vez crea al ajolote y lo guarda; la segunda lo recupera

![la primera vez crea al ajolote y lo guarda; la segunda lo recupera](capturas/tests/casos/test_servicio_test__01.png)

✅ 2. sincronizar en segundo plano programa hambre, crítico y 3 sorpresas

![sincronizar en segundo plano programa hambre, crítico y 3 sorpresas](capturas/tests/casos/test_servicio_test__02.png)

✅ 3. sincronizar sin permiso no se programa NADA y se limpia lo anterior

![sincronizar sin permiso no se programa NADA y se limpia lo anterior](capturas/tests/casos/test_servicio_test__03.png)

✅ 4. sincronizar es idempotente: sincronizar dos veces deja lo mismo (sin duplicados)

![sincronizar es idempotente: sincronizar dos veces deja lo mismo (sin duplicados)](capturas/tests/casos/test_servicio_test__04.png)

✅ 5. alimentar reemplaza el aviso viejo (nada de notificaciones obsoletas) tras comer a las 15:00, el hambre se reprograma a las 19:30 y el crítico a las 8:00

![alimentar reemplaza el aviso viejo (nada de notificaciones obsoletas) tras comer a las 15:00, el hambre se reprograma a las 19:30 y el crítico a las 8:00](capturas/tests/casos/test_servicio_test__05.png)

✅ 6. primer plano / segundo plano mirando la app NO se programa hambre, pero sí las sorpresas

![primer plano / segundo plano mirando la app NO se programa hambre, pero sí las sorpresas](capturas/tests/casos/test_servicio_test__06.png)

✅ 7. primer plano / segundo plano al salir de la app vuelve a programar el hambre

![primer plano / segundo plano al salir de la app vuelve a programar el hambre](capturas/tests/casos/test_servicio_test__07.png)

✅ 8. preferencias del usuario apagar "hambre" quita 1 y 2, y se recuerda

![preferencias del usuario apagar "hambre" quita 1 y 2, y se recuerda](capturas/tests/casos/test_servicio_test__08.png)

✅ 9. preferencias del usuario apagar "sorpresas" deja solo hambre

![preferencias del usuario apagar "sorpresas" deja solo hambre](capturas/tests/casos/test_servicio_test__09.png)

✅ 10. modo clase (tiempo acelerado) con ritmo 600, hambre a los 6 min y crítico a los 8.5 min; ambos se conservan

![modo clase (tiempo acelerado) con ritmo 600, hambre a los 6 min y crítico a los 8.5 min; ambos se conservan](capturas/tests/casos/test_servicio_test__10.png)

✅ 11. toques en notificaciones arranque desde cerrada: el payload decide la pantalla

![toques en notificaciones arranque desde cerrada: el payload decide la pantalla](capturas/tests/casos/test_servicio_test__11.png)

✅ 12. toques en notificaciones sin notificación de arranque, abre en inicio

![toques en notificaciones sin notificación de arranque, abre en inicio](capturas/tests/casos/test_servicio_test__12.png)

✅ 13. toques en notificaciones payload corrupto, abre en inicio

![toques en notificaciones payload corrupto, abre en inicio](capturas/tests/casos/test_servicio_test__13.png)

✅ 14. probarAhora muestra una notificación inmediata

![probarAhora muestra una notificación inmediata](capturas/tests/casos/test_servicio_test__14.png)

### `test/vm_test.dart`

✅ 10 casos en verde.

✅ 1. al iniciar NO pide permiso (se pide en contexto, no al arrancar)

![al iniciar NO pide permiso (se pide en contexto, no al arrancar)](capturas/tests/casos/test_vm_test__01.png)

✅ 2. activarAvisos pide permiso y, si lo dan, programa avisos

![activarAvisos pide permiso y, si lo dan, programa avisos](capturas/tests/casos/test_vm_test__02.png)

✅ 3. si el usuario rechaza, no se programa nada y la siguiente vez lo mandamos a Ajustes

![si el usuario rechaza, no se programa nada y la siguiente vez lo mandamos a Ajustes](capturas/tests/casos/test_vm_test__03.png)

✅ 4. alimentar con la panza llena avisa con cariño, sin tronar

![alimentar con la panza llena avisa con cariño, sin tronar](capturas/tests/casos/test_vm_test__04.png)

✅ 5. alimentar con hambre sube la saciedad

![alimentar con hambre sube la saciedad](capturas/tests/casos/test_vm_test__05.png)

✅ 6. toques en notificaciones tocar un aviso de hambre resalta el botón de alimentar

![toques en notificaciones tocar un aviso de hambre resalta el botón de alimentar](capturas/tests/casos/test_vm_test__06.png)

✅ 7. toques en notificaciones el botón "Dar de comer" de la notificación alimenta de una vez

![toques en notificaciones el botón "Dar de comer" de la notificación alimenta de una vez](capturas/tests/casos/test_vm_test__07.png)

✅ 8. toques en notificaciones arrancar desde la notificación alimentarYa también alimenta

![toques en notificaciones arrancar desde la notificación alimentarYa también alimenta](capturas/tests/casos/test_vm_test__08.png)

✅ 9. ciclo de vida: al pausar se programa el hambre; al volver, se quita

![ciclo de vida: al pausar se programa el hambre; al volver, se quita](capturas/tests/casos/test_vm_test__09.png)

✅ 10. apagar una categoría desde la VM se refleja en lo programado

![apagar una categoría desde la VM se refleja en lo programado](capturas/tests/casos/test_vm_test__10.png)

<!-- capturas-tests:fin -->
