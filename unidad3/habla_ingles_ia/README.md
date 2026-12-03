# habla_ingles_ia

A new Flutter project.

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

Cada imagen recorta la salida real de **ese caso** de la ejecución completa del archivo:
`flutter test <archivo> --reporter expanded` (o `node --test` para el proxy).
Se muestran todos los casos, uno por uno, incluidos los fallos.

### `test/comparador_test.dart`

✅ 12 casos en verde.

<details><summary>✅ 1. normalizar minúsculas, sin puntuación, conserva apóstrofos</summary>

![normalizar minúsculas, sin puntuación, conserva apóstrofos](capturas/tests/casos/test_comparador_test__01.png)

</details>

<details><summary>✅ 2. normalizar apóstrofo tipográfico</summary>

![normalizar apóstrofo tipográfico](capturas/tests/casos/test_comparador_test__02.png)

</details>

<details><summary>✅ 3. normalizar espacios múltiples y vacío</summary>

![normalizar espacios múltiples y vacío](capturas/tests/casos/test_comparador_test__03.png)

</details>

<details><summary>✅ 4. distancia y similitud Levenshtein clásico</summary>

![distancia y similitud Levenshtein clásico](capturas/tests/casos/test_comparador_test__04.png)

</details>

<details><summary>✅ 5. distancia y similitud similitud 0..1</summary>

![distancia y similitud similitud 0..1](capturas/tests/casos/test_comparador_test__05.png)

</details>

<details><summary>✅ 6. comparar idéntico (ignora mayúsculas y signos) = 100%</summary>

![comparar idéntico (ignora mayúsculas y signos) = 100%](capturas/tests/casos/test_comparador_test__06.png)

</details>

<details><summary>✅ 7. comparar par mínimo ship/sheep + think/tink</summary>

![comparar par mínimo ship/sheep + think/tink](capturas/tests/casos/test_comparador_test__07.png)

</details>

<details><summary>✅ 8. comparar palabra omitida</summary>

![comparar palabra omitida](capturas/tests/casos/test_comparador_test__08.png)

</details>

<details><summary>✅ 9. comparar palabra sobrante resta 0.25</summary>

![comparar palabra sobrante resta 0.25](capturas/tests/casos/test_comparador_test__09.png)

</details>

<details><summary>✅ 10. comparar no dijo nada = 0 y todo omitido</summary>

![comparar no dijo nada = 0 y todo omitido](capturas/tests/casos/test_comparador_test__10.png)

</details>

<details><summary>✅ 11. comparar esperado vacío no divide entre cero</summary>

![comparar esperado vacío no divide entre cero](capturas/tests/casos/test_comparador_test__11.png)

</details>

<details><summary>✅ 12. comparar el puntaje nunca baja de 0 ni pasa de 1</summary>

![comparar el puntaje nunca baja de 0 ni pasa de 1](capturas/tests/casos/test_comparador_test__12.png)

</details>

### `test/proxy.test.js`

✅ 12 casos en verde.

<details><summary>✅ 1. prompt: contiene las reglas pedagógicas y la defensa contra inyección</summary>

![prompt: contiene las reglas pedagógicas y la defensa contra inyección](capturas/tests/casos/test_proxy.test__01.png)

</details>

<details><summary>✅ 2. prompt: nivel o modo inválido lanza</summary>

![prompt: nivel o modo inválido lanza](capturas/tests/casos/test_proxy.test__02.png)

</details>

<details><summary>✅ 3. solicitud válida pasa</summary>

![solicitud válida pasa](capturas/tests/casos/test_proxy.test__03.png)

</details>

<details><summary>✅ 4. solicitud: rechaza nivel, mensajes vacíos, texto largo y roles mal alternados</summary>

![solicitud: rechaza nivel, mensajes vacíos, texto largo y roles mal alternados](capturas/tests/casos/test_proxy.test__04.png)

</details>

<details><summary>✅ 5. respuesta: extrae JSON aunque venga con cercas de markdown</summary>

![respuesta: extrae JSON aunque venga con cercas de markdown](capturas/tests/casos/test_proxy.test__05.png)

</details>

<details><summary>✅ 6. respuesta: descarta correcciones incompletas y recorta a 5</summary>

![respuesta: descarta correcciones incompletas y recorta a 5](capturas/tests/casos/test_proxy.test__06.png)

</details>

<details><summary>✅ 7. respuesta: texto sin JSON o sin "respuesta" lanza</summary>

![respuesta: texto sin JSON o sin "respuesta" lanza](capturas/tests/casos/test_proxy.test__07.png)

</details>

<details><summary>✅ 8. servidor: envía llave y prompt al modelo y devuelve JSON validado</summary>

![servidor: envía llave y prompt al modelo y devuelve JSON validado](capturas/tests/casos/test_proxy.test__08.png)

</details>

<details><summary>✅ 9. servidor: 400 con solicitud inválida y 404 en otra ruta</summary>

![servidor: 400 con solicitud inválida y 404 en otra ruta](capturas/tests/casos/test_proxy.test__09.png)

</details>

<details><summary>✅ 10. servidor: si el modelo falla o devuelve basura, 502 sin filtrar detalles</summary>

![servidor: si el modelo falla o devuelve basura, 502 sin filtrar detalles](capturas/tests/casos/test_proxy.test__10.png)

</details>

<details><summary>✅ 11. servidor: limita solicitudes por minuto (429)</summary>

![servidor: limita solicitudes por minuto (429)](capturas/tests/casos/test_proxy.test__11.png)

</details>

<details><summary>✅ 12. servidor: exige token de app si está configurado</summary>

![servidor: exige token de app si está configurado](capturas/tests/casos/test_proxy.test__12.png)

</details>

### `test/repaso_progreso_test.dart`

✅ 20 casos en verde.

<details><summary>✅ 1. SM-2 secuencia 4, 5, 5, 2</summary>

![SM-2 secuencia 4, 5, 5, 2](capturas/tests/casos/test_repaso_progreso_test__01.png)

</details>

<details><summary>✅ 2. SM-2 la facilidad nunca baja de 1.3</summary>

![SM-2 la facilidad nunca baja de 1.3](capturas/tests/casos/test_repaso_progreso_test__02.png)

</details>

<details><summary>✅ 3. SM-2 la próxima fecha se cuenta en días completos</summary>

![SM-2 la próxima fecha se cuenta en días completos](capturas/tests/casos/test_repaso_progreso_test__03.png)

</details>

<details><summary>✅ 4. SM-2 vencida si la fecha llegó (sin importar la hora)</summary>

![SM-2 vencida si la fecha llegó (sin importar la hora)](capturas/tests/casos/test_repaso_progreso_test__04.png)

</details>

<details><summary>✅ 5. SM-2 calidad fuera de rango lanza</summary>

![SM-2 calidad fuera de rango lanza](capturas/tests/casos/test_repaso_progreso_test__05.png)

</details>

<details><summary>✅ 6. SM-2 calidadDesdePuntaje</summary>

![SM-2 calidadDesdePuntaje](capturas/tests/casos/test_repaso_progreso_test__06.png)

</details>

<details><summary>✅ 7. SM-2 JSON de ida y vuelta y dato dañado</summary>

![SM-2 JSON de ida y vuelta y dato dañado](capturas/tests/casos/test_repaso_progreso_test__07.png)

</details>

<details><summary>✅ 8. SM-2 mazo: registra, programa y lista pendientes</summary>

![SM-2 mazo: registra, programa y lista pendientes](capturas/tests/casos/test_repaso_progreso_test__08.png)

</details>

<details><summary>✅ 9. Progreso EMA: el primer intento fija el valor; luego pesa 30%</summary>

![Progreso EMA: el primer intento fija el valor; luego pesa 30%](capturas/tests/casos/test_repaso_progreso_test__09.png)

</details>

<details><summary>✅ 10. Progreso habilidad sin datos vale 0.5</summary>

![Progreso habilidad sin datos vale 0.5](capturas/tests/casos/test_repaso_progreso_test__10.png)

</details>

<details><summary>✅ 11. Progreso puntaje fuera de rango se recorta</summary>

![Progreso puntaje fuera de rango se recorta](capturas/tests/casos/test_repaso_progreso_test__11.png)

</details>

<details><summary>✅ 12. Progreso racha: mismo día, día siguiente y día perdido</summary>

![Progreso racha: mismo día, día siguiente y día perdido](capturas/tests/casos/test_repaso_progreso_test__12.png)

</details>

<details><summary>✅ 13. Progreso la habilidad más débil</summary>

![Progreso la habilidad más débil](capturas/tests/casos/test_repaso_progreso_test__13.png)

</details>

<details><summary>✅ 14. Progreso subir de nivel exige dominio e intentos en TODAS las habilidades y reinicia</summary>

![Progreso subir de nivel exige dominio e intentos en TODAS las habilidades y reinicia](capturas/tests/casos/test_repaso_progreso_test__14.png)

</details>

<details><summary>✅ 15. Progreso con una habilidad floja no sube</summary>

![Progreso con una habilidad floja no sube](capturas/tests/casos/test_repaso_progreso_test__15.png)

</details>

<details><summary>✅ 16. Progreso JSON de ida y vuelta</summary>

![Progreso JSON de ida y vuelta](capturas/tests/casos/test_repaso_progreso_test__16.png)

</details>

<details><summary>✅ 17. plan diario suma exactamente los minutos pedidos</summary>

![plan diario suma exactamente los minutos pedidos](capturas/tests/casos/test_repaso_progreso_test__17.png)

</details>

<details><summary>✅ 18. plan diario reparto concreto con escritura débil (20 min)</summary>

![plan diario reparto concreto con escritura débil (20 min)](capturas/tests/casos/test_repaso_progreso_test__18.png)

</details>

<details><summary>✅ 19. plan diario la habilidad débil recibe más tiempo que con su peso base</summary>

![plan diario la habilidad débil recibe más tiempo que con su peso base](capturas/tests/casos/test_repaso_progreso_test__19.png)

</details>

<details><summary>✅ 20. plan diario toda habilidad recibe al menos 1 minuto en una sesión de 10</summary>

![plan diario toda habilidad recibe al menos 1 minuto en una sesión de 10](capturas/tests/casos/test_repaso_progreso_test__20.png)

</details>

### `test/tutor_test.dart`

✅ 17 casos en verde.

<details><summary>✅ 1. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) JSON limpio</summary>

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) JSON limpio](capturas/tests/casos/test_tutor_test__01.png)

</details>

<details><summary>✅ 2. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) JSON envuelto en cercas de markdown</summary>

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) JSON envuelto en cercas de markdown](capturas/tests/casos/test_tutor_test__02.png)

</details>

<details><summary>✅ 3. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) descarta correcciones incompletas y limita a 5</summary>

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) descarta correcciones incompletas y limita a 5](capturas/tests/casos/test_tutor_test__03.png)

</details>

<details><summary>✅ 4. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) textos vacíos o demasiado largos se ignoran</summary>

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) textos vacíos o demasiado largos se ignoran](capturas/tests/casos/test_tutor_test__04.png)

</details>

<details><summary>✅ 5. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) basura lanza TutorInvalido</summary>

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) basura lanza TutorInvalido](capturas/tests/casos/test_tutor_test__05.png)

</details>

<details><summary>✅ 6. TutorSimulado corrige "I am agree"</summary>

![TutorSimulado corrige "I am agree"](capturas/tests/casos/test_tutor_test__06.png)

</details>

<details><summary>✅ 7. TutorSimulado tercera persona: he go → he goes</summary>

![TutorSimulado tercera persona: he go → he goes](capturas/tests/casos/test_tutor_test__07.png)

</details>

<details><summary>✅ 8. TutorSimulado máximo 2 correcciones por turno</summary>

![TutorSimulado máximo 2 correcciones por turno](capturas/tests/casos/test_tutor_test__08.png)

</details>

<details><summary>✅ 9. TutorSimulado texto correcto no recibe correcciones</summary>

![TutorSimulado texto correcto no recibe correcciones](capturas/tests/casos/test_tutor_test__09.png)

</details>

<details><summary>✅ 10. TutorHttp exige HTTPS</summary>

![TutorHttp exige HTTPS](capturas/tests/casos/test_tutor_test__10.png)

</details>

<details><summary>✅ 11. TutorHttp permite http solo a localhost y solo si se autoriza</summary>

![TutorHttp permite http solo a localhost y solo si se autoriza](capturas/tests/casos/test_tutor_test__11.png)

</details>

<details><summary>✅ 12. TutorHttp envía nivel, modo, roles y token; interpreta la respuesta</summary>

![TutorHttp envía nivel, modo, roles y token; interpreta la respuesta](capturas/tests/casos/test_tutor_test__12.png)

</details>

<details><summary>✅ 13. TutorHttp recorta el historial a los últimos 20 mensajes y los textos a 500 caracteres</summary>

![TutorHttp recorta el historial a los últimos 20 mensajes y los textos a 500 caracteres](capturas/tests/casos/test_tutor_test__13.png)

</details>

<details><summary>✅ 14. TutorHttp estado distinto de 200 → TutorNoDisponible</summary>

![TutorHttp estado distinto de 200 → TutorNoDisponible](capturas/tests/casos/test_tutor_test__14.png)

</details>

<details><summary>✅ 15. TutorHttp error de red → TutorNoDisponible</summary>

![TutorHttp error de red → TutorNoDisponible](capturas/tests/casos/test_tutor_test__15.png)

</details>

<details><summary>✅ 16. TutorHttp respuesta con forma incorrecta → TutorInvalido</summary>

![TutorHttp respuesta con forma incorrecta → TutorInvalido](capturas/tests/casos/test_tutor_test__16.png)

</details>

<details><summary>✅ 17. TutorHttp acentos y ñ llegan bien (UTF-8)</summary>

![TutorHttp acentos y ñ llegan bien (UTF-8)](capturas/tests/casos/test_tutor_test__17.png)

</details>

### `test/vms_test.dart`

✅ 29 casos en verde.

<details><summary>✅ 1. PronunciacionViewModel compara, registra el intento y crea tarjeta de repaso</summary>

![PronunciacionViewModel compara, registra el intento y crea tarjeta de repaso](capturas/tests/casos/test_vms_test__01.png)

</details>

<details><summary>✅ 2. PronunciacionViewModel silencio → mensaje amable y no registra nada</summary>

![PronunciacionViewModel silencio → mensaje amable y no registra nada](capturas/tests/casos/test_vms_test__02.png)

</details>

<details><summary>✅ 3. PronunciacionViewModel el modelo lento usa velocidad 0.6</summary>

![PronunciacionViewModel el modelo lento usa velocidad 0.6](capturas/tests/casos/test_vms_test__03.png)

</details>

<details><summary>✅ 4. PronunciacionViewModel un error del micrófono no revela detalles</summary>

![PronunciacionViewModel un error del micrófono no revela detalles](capturas/tests/casos/test_vms_test__04.png)

</details>

<details><summary>✅ 5. PronunciacionViewModel siguiente avanza y limpia el resultado</summary>

![PronunciacionViewModel siguiente avanza y limpia el resultado](capturas/tests/casos/test_vms_test__05.png)

</details>

<details><summary>✅ 6. PronunciacionViewModel doble toque en "Escuchar" se ignora mientras habla</summary>

![PronunciacionViewModel doble toque en "Escuchar" se ignora mientras habla](capturas/tests/casos/test_vms_test__06.png)

</details>

<details><summary>✅ 7. DictadoViewModel exige escuchar primero</summary>

![DictadoViewModel exige escuchar primero](capturas/tests/casos/test_vms_test__07.png)

</details>

<details><summary>✅ 8. DictadoViewModel puntúa el oído y registra</summary>

![DictadoViewModel puntúa el oído y registra](capturas/tests/casos/test_vms_test__08.png)

</details>

<details><summary>✅ 9. DictadoViewModel texto vacío</summary>

![DictadoViewModel texto vacío](capturas/tests/casos/test_vms_test__09.png)

</details>

<details><summary>✅ 10. DictadoViewModel siguiente reinicia las reproducciones</summary>

![DictadoViewModel siguiente reinicia las reproducciones](capturas/tests/casos/test_vms_test__10.png)

</details>

<details><summary>✅ 11. LecturaViewModel puntúa cuando se responden todas, una sola vez</summary>

![LecturaViewModel puntúa cuando se responden todas, una sola vez](capturas/tests/casos/test_vms_test__11.png)

</details>

<details><summary>✅ 12. LecturaViewModel opciones o preguntas inexistentes se ignoran</summary>

![LecturaViewModel opciones o preguntas inexistentes se ignoran](capturas/tests/casos/test_vms_test__12.png)

</details>

<details><summary>✅ 13. LecturaViewModel siguienteTexto reinicia</summary>

![LecturaViewModel siguienteTexto reinicia](capturas/tests/casos/test_vms_test__13.png)

</details>

<details><summary>✅ 14. EscrituraViewModel menos de 5 palabras no se envía</summary>

![EscrituraViewModel menos de 5 palabras no se envía](capturas/tests/casos/test_vms_test__14.png)

</details>

<details><summary>✅ 15. EscrituraViewModel texto con un error → puntaje 0.8 y se registra</summary>

![EscrituraViewModel texto con un error → puntaje 0.8 y se registra](capturas/tests/casos/test_vms_test__15.png)

</details>

<details><summary>✅ 16. EscrituraViewModel puntajeDe</summary>

![EscrituraViewModel puntajeDe](capturas/tests/casos/test_vms_test__16.png)

</details>

<details><summary>✅ 17. ConversacionViewModel inicia con un saludo del tutor, una sola vez</summary>

![ConversacionViewModel inicia con un saludo del tutor, una sola vez](capturas/tests/casos/test_vms_test__17.png)

</details>

<details><summary>✅ 18. ConversacionViewModel turno completo: mensajes, correcciones, voz y progreso</summary>

![ConversacionViewModel turno completo: mensajes, correcciones, voz y progreso](capturas/tests/casos/test_vms_test__18.png)

</details>

<details><summary>✅ 19. ConversacionViewModel sin autoVoz el tutor no habla</summary>

![ConversacionViewModel sin autoVoz el tutor no habla](capturas/tests/casos/test_vms_test__19.png)

</details>

<details><summary>✅ 20. ConversacionViewModel si el tutor falla: mensaje genérico, historial sin duplicar roles y texto recuperable</summary>

![ConversacionViewModel si el tutor falla: mensaje genérico, historial sin duplicar roles y texto recuperable](capturas/tests/casos/test_vms_test__20.png)

</details>

<details><summary>✅ 21. ConversacionViewModel mensajes vacíos o enormes se rechazan sin llamar al tutor</summary>

![ConversacionViewModel mensajes vacíos o enormes se rechazan sin llamar al tutor](capturas/tests/casos/test_vms_test__21.png)

</details>

<details><summary>✅ 22. ConversacionViewModel dictar: reconoce la voz y la envía</summary>

![ConversacionViewModel dictar: reconoce la voz y la envía](capturas/tests/casos/test_vms_test__22.png)

</details>

<details><summary>✅ 23. ConversacionViewModel puntajeTurno</summary>

![ConversacionViewModel puntajeTurno](capturas/tests/casos/test_vms_test__23.png)

</details>

<details><summary>✅ 24. AprendizajeViewModel y persistencia guarda y recupera progreso y tarjetas</summary>

![AprendizajeViewModel y persistencia guarda y recupera progreso y tarjetas](capturas/tests/casos/test_vms_test__24.png)

</details>

<details><summary>✅ 25. AprendizajeViewModel y persistencia un fallo al guardar no interrumpe la práctica</summary>

![AprendizajeViewModel y persistencia un fallo al guardar no interrumpe la práctica](capturas/tests/casos/test_vms_test__25.png)

</details>

<details><summary>✅ 26. AprendizajeViewModel y persistencia plan de 20 minutos</summary>

![AprendizajeViewModel y persistencia plan de 20 minutos](capturas/tests/casos/test_vms_test__26.png)

</details>

<details><summary>✅ 27. RepasoViewModel hay que ver la respuesta antes de calificar</summary>

![RepasoViewModel hay que ver la respuesta antes de calificar](capturas/tests/casos/test_vms_test__27.png)

</details>

<details><summary>✅ 28. RepasoViewModel calificar bien la saca de la cola y la aleja</summary>

![RepasoViewModel calificar bien la saca de la cola y la aleja](capturas/tests/casos/test_vms_test__28.png)

</details>

<details><summary>✅ 29. RepasoViewModel "otra vez" la vuelve a poner al final de la cola</summary>

![RepasoViewModel "otra vez" la vuelve a poner al final de la cola](capturas/tests/casos/test_vms_test__29.png)

</details>

<!-- capturas-tests:fin -->
