# habla_ingles_ia

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

### `test/comparador_test.dart`

✅ 12 casos en verde.

✅ 1. normalizar minúsculas, sin puntuación, conserva apóstrofos

![normalizar minúsculas, sin puntuación, conserva apóstrofos](capturas/tests/casos/test_comparador_test__01.png)

✅ 2. normalizar apóstrofo tipográfico

![normalizar apóstrofo tipográfico](capturas/tests/casos/test_comparador_test__02.png)

✅ 3. normalizar espacios múltiples y vacío

![normalizar espacios múltiples y vacío](capturas/tests/casos/test_comparador_test__03.png)

✅ 4. distancia y similitud Levenshtein clásico

![distancia y similitud Levenshtein clásico](capturas/tests/casos/test_comparador_test__04.png)

✅ 5. distancia y similitud similitud 0..1

![distancia y similitud similitud 0..1](capturas/tests/casos/test_comparador_test__05.png)

✅ 6. comparar idéntico (ignora mayúsculas y signos) = 100%

![comparar idéntico (ignora mayúsculas y signos) = 100%](capturas/tests/casos/test_comparador_test__06.png)

✅ 7. comparar par mínimo ship/sheep + think/tink

![comparar par mínimo ship/sheep + think/tink](capturas/tests/casos/test_comparador_test__07.png)

✅ 8. comparar palabra omitida

![comparar palabra omitida](capturas/tests/casos/test_comparador_test__08.png)

✅ 9. comparar palabra sobrante resta 0.25

![comparar palabra sobrante resta 0.25](capturas/tests/casos/test_comparador_test__09.png)

✅ 10. comparar no dijo nada = 0 y todo omitido

![comparar no dijo nada = 0 y todo omitido](capturas/tests/casos/test_comparador_test__10.png)

✅ 11. comparar esperado vacío no divide entre cero

![comparar esperado vacío no divide entre cero](capturas/tests/casos/test_comparador_test__11.png)

✅ 12. comparar el puntaje nunca baja de 0 ni pasa de 1

![comparar el puntaje nunca baja de 0 ni pasa de 1](capturas/tests/casos/test_comparador_test__12.png)

### `test/proxy.test.js`

✅ 12 casos en verde.

✅ 1. prompt: contiene las reglas pedagógicas y la defensa contra inyección

![prompt: contiene las reglas pedagógicas y la defensa contra inyección](capturas/tests/casos/test_proxy.test__01.png)

✅ 2. prompt: nivel o modo inválido lanza

![prompt: nivel o modo inválido lanza](capturas/tests/casos/test_proxy.test__02.png)

✅ 3. solicitud válida pasa

![solicitud válida pasa](capturas/tests/casos/test_proxy.test__03.png)

✅ 4. solicitud: rechaza nivel, mensajes vacíos, texto largo y roles mal alternados

![solicitud: rechaza nivel, mensajes vacíos, texto largo y roles mal alternados](capturas/tests/casos/test_proxy.test__04.png)

✅ 5. respuesta: extrae JSON aunque venga con cercas de markdown

![respuesta: extrae JSON aunque venga con cercas de markdown](capturas/tests/casos/test_proxy.test__05.png)

✅ 6. respuesta: descarta correcciones incompletas y recorta a 5

![respuesta: descarta correcciones incompletas y recorta a 5](capturas/tests/casos/test_proxy.test__06.png)

✅ 7. respuesta: texto sin JSON o sin "respuesta" lanza

![respuesta: texto sin JSON o sin "respuesta" lanza](capturas/tests/casos/test_proxy.test__07.png)

✅ 8. servidor: envía llave y prompt al modelo y devuelve JSON validado

![servidor: envía llave y prompt al modelo y devuelve JSON validado](capturas/tests/casos/test_proxy.test__08.png)

✅ 9. servidor: 400 con solicitud inválida y 404 en otra ruta

![servidor: 400 con solicitud inválida y 404 en otra ruta](capturas/tests/casos/test_proxy.test__09.png)

✅ 10. servidor: si el modelo falla o devuelve basura, 502 sin filtrar detalles

![servidor: si el modelo falla o devuelve basura, 502 sin filtrar detalles](capturas/tests/casos/test_proxy.test__10.png)

✅ 11. servidor: limita solicitudes por minuto (429)

![servidor: limita solicitudes por minuto (429)](capturas/tests/casos/test_proxy.test__11.png)

✅ 12. servidor: exige token de app si está configurado

![servidor: exige token de app si está configurado](capturas/tests/casos/test_proxy.test__12.png)

### `test/repaso_progreso_test.dart`

✅ 20 casos en verde.

✅ 1. SM-2 secuencia 4, 5, 5, 2

![SM-2 secuencia 4, 5, 5, 2](capturas/tests/casos/test_repaso_progreso_test__01.png)

✅ 2. SM-2 la facilidad nunca baja de 1.3

![SM-2 la facilidad nunca baja de 1.3](capturas/tests/casos/test_repaso_progreso_test__02.png)

✅ 3. SM-2 la próxima fecha se cuenta en días completos

![SM-2 la próxima fecha se cuenta en días completos](capturas/tests/casos/test_repaso_progreso_test__03.png)

✅ 4. SM-2 vencida si la fecha llegó (sin importar la hora)

![SM-2 vencida si la fecha llegó (sin importar la hora)](capturas/tests/casos/test_repaso_progreso_test__04.png)

✅ 5. SM-2 calidad fuera de rango lanza

![SM-2 calidad fuera de rango lanza](capturas/tests/casos/test_repaso_progreso_test__05.png)

✅ 6. SM-2 calidadDesdePuntaje

![SM-2 calidadDesdePuntaje](capturas/tests/casos/test_repaso_progreso_test__06.png)

✅ 7. SM-2 JSON de ida y vuelta y dato dañado

![SM-2 JSON de ida y vuelta y dato dañado](capturas/tests/casos/test_repaso_progreso_test__07.png)

✅ 8. SM-2 mazo: registra, programa y lista pendientes

![SM-2 mazo: registra, programa y lista pendientes](capturas/tests/casos/test_repaso_progreso_test__08.png)

✅ 9. Progreso EMA: el primer intento fija el valor; luego pesa 30%

![Progreso EMA: el primer intento fija el valor; luego pesa 30%](capturas/tests/casos/test_repaso_progreso_test__09.png)

✅ 10. Progreso habilidad sin datos vale 0.5

![Progreso habilidad sin datos vale 0.5](capturas/tests/casos/test_repaso_progreso_test__10.png)

✅ 11. Progreso puntaje fuera de rango se recorta

![Progreso puntaje fuera de rango se recorta](capturas/tests/casos/test_repaso_progreso_test__11.png)

✅ 12. Progreso racha: mismo día, día siguiente y día perdido

![Progreso racha: mismo día, día siguiente y día perdido](capturas/tests/casos/test_repaso_progreso_test__12.png)

✅ 13. Progreso la habilidad más débil

![Progreso la habilidad más débil](capturas/tests/casos/test_repaso_progreso_test__13.png)

✅ 14. Progreso subir de nivel exige dominio e intentos en TODAS las habilidades y reinicia

![Progreso subir de nivel exige dominio e intentos en TODAS las habilidades y reinicia](capturas/tests/casos/test_repaso_progreso_test__14.png)

✅ 15. Progreso con una habilidad floja no sube

![Progreso con una habilidad floja no sube](capturas/tests/casos/test_repaso_progreso_test__15.png)

✅ 16. Progreso JSON de ida y vuelta

![Progreso JSON de ida y vuelta](capturas/tests/casos/test_repaso_progreso_test__16.png)

✅ 17. plan diario suma exactamente los minutos pedidos

![plan diario suma exactamente los minutos pedidos](capturas/tests/casos/test_repaso_progreso_test__17.png)

✅ 18. plan diario reparto concreto con escritura débil (20 min)

![plan diario reparto concreto con escritura débil (20 min)](capturas/tests/casos/test_repaso_progreso_test__18.png)

✅ 19. plan diario la habilidad débil recibe más tiempo que con su peso base

![plan diario la habilidad débil recibe más tiempo que con su peso base](capturas/tests/casos/test_repaso_progreso_test__19.png)

✅ 20. plan diario toda habilidad recibe al menos 1 minuto en una sesión de 10

![plan diario toda habilidad recibe al menos 1 minuto en una sesión de 10](capturas/tests/casos/test_repaso_progreso_test__20.png)

### `test/tutor_test.dart`

✅ 17 casos en verde.

✅ 1. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) JSON limpio

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) JSON limpio](capturas/tests/casos/test_tutor_test__01.png)

✅ 2. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) JSON envuelto en cercas de markdown

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) JSON envuelto en cercas de markdown](capturas/tests/casos/test_tutor_test__02.png)

✅ 3. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) descarta correcciones incompletas y limita a 5

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) descarta correcciones incompletas y limita a 5](capturas/tests/casos/test_tutor_test__03.png)

✅ 4. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) textos vacíos o demasiado largos se ignoran

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) textos vacíos o demasiado largos se ignoran](capturas/tests/casos/test_tutor_test__04.png)

✅ 5. RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) basura lanza TutorInvalido

![RespuestaTutor.desdeTexto (la salida de la IA es entrada NO confiable) basura lanza TutorInvalido](capturas/tests/casos/test_tutor_test__05.png)

✅ 6. TutorSimulado corrige "I am agree"

![TutorSimulado corrige "I am agree"](capturas/tests/casos/test_tutor_test__06.png)

✅ 7. TutorSimulado tercera persona: he go → he goes

![TutorSimulado tercera persona: he go → he goes](capturas/tests/casos/test_tutor_test__07.png)

✅ 8. TutorSimulado máximo 2 correcciones por turno

![TutorSimulado máximo 2 correcciones por turno](capturas/tests/casos/test_tutor_test__08.png)

✅ 9. TutorSimulado texto correcto no recibe correcciones

![TutorSimulado texto correcto no recibe correcciones](capturas/tests/casos/test_tutor_test__09.png)

✅ 10. TutorHttp exige HTTPS

![TutorHttp exige HTTPS](capturas/tests/casos/test_tutor_test__10.png)

✅ 11. TutorHttp permite http solo a localhost y solo si se autoriza

![TutorHttp permite http solo a localhost y solo si se autoriza](capturas/tests/casos/test_tutor_test__11.png)

✅ 12. TutorHttp envía nivel, modo, roles y token; interpreta la respuesta

![TutorHttp envía nivel, modo, roles y token; interpreta la respuesta](capturas/tests/casos/test_tutor_test__12.png)

✅ 13. TutorHttp recorta el historial a los últimos 20 mensajes y los textos a 500 caracteres

![TutorHttp recorta el historial a los últimos 20 mensajes y los textos a 500 caracteres](capturas/tests/casos/test_tutor_test__13.png)

✅ 14. TutorHttp estado distinto de 200 → TutorNoDisponible

![TutorHttp estado distinto de 200 → TutorNoDisponible](capturas/tests/casos/test_tutor_test__14.png)

✅ 15. TutorHttp error de red → TutorNoDisponible

![TutorHttp error de red → TutorNoDisponible](capturas/tests/casos/test_tutor_test__15.png)

✅ 16. TutorHttp respuesta con forma incorrecta → TutorInvalido

![TutorHttp respuesta con forma incorrecta → TutorInvalido](capturas/tests/casos/test_tutor_test__16.png)

✅ 17. TutorHttp acentos y ñ llegan bien (UTF-8)

![TutorHttp acentos y ñ llegan bien (UTF-8)](capturas/tests/casos/test_tutor_test__17.png)

### `test/vms_test.dart`

✅ 29 casos en verde.

✅ 1. PronunciacionViewModel compara, registra el intento y crea tarjeta de repaso

![PronunciacionViewModel compara, registra el intento y crea tarjeta de repaso](capturas/tests/casos/test_vms_test__01.png)

✅ 2. PronunciacionViewModel silencio → mensaje amable y no registra nada

![PronunciacionViewModel silencio → mensaje amable y no registra nada](capturas/tests/casos/test_vms_test__02.png)

✅ 3. PronunciacionViewModel el modelo lento usa velocidad 0.6

![PronunciacionViewModel el modelo lento usa velocidad 0.6](capturas/tests/casos/test_vms_test__03.png)

✅ 4. PronunciacionViewModel un error del micrófono no revela detalles

![PronunciacionViewModel un error del micrófono no revela detalles](capturas/tests/casos/test_vms_test__04.png)

✅ 5. PronunciacionViewModel siguiente avanza y limpia el resultado

![PronunciacionViewModel siguiente avanza y limpia el resultado](capturas/tests/casos/test_vms_test__05.png)

✅ 6. PronunciacionViewModel doble toque en "Escuchar" se ignora mientras habla

![PronunciacionViewModel doble toque en "Escuchar" se ignora mientras habla](capturas/tests/casos/test_vms_test__06.png)

✅ 7. DictadoViewModel exige escuchar primero

![DictadoViewModel exige escuchar primero](capturas/tests/casos/test_vms_test__07.png)

✅ 8. DictadoViewModel puntúa el oído y registra

![DictadoViewModel puntúa el oído y registra](capturas/tests/casos/test_vms_test__08.png)

✅ 9. DictadoViewModel texto vacío

![DictadoViewModel texto vacío](capturas/tests/casos/test_vms_test__09.png)

✅ 10. DictadoViewModel siguiente reinicia las reproducciones

![DictadoViewModel siguiente reinicia las reproducciones](capturas/tests/casos/test_vms_test__10.png)

✅ 11. LecturaViewModel puntúa cuando se responden todas, una sola vez

![LecturaViewModel puntúa cuando se responden todas, una sola vez](capturas/tests/casos/test_vms_test__11.png)

✅ 12. LecturaViewModel opciones o preguntas inexistentes se ignoran

![LecturaViewModel opciones o preguntas inexistentes se ignoran](capturas/tests/casos/test_vms_test__12.png)

✅ 13. LecturaViewModel siguienteTexto reinicia

![LecturaViewModel siguienteTexto reinicia](capturas/tests/casos/test_vms_test__13.png)

✅ 14. EscrituraViewModel menos de 5 palabras no se envía

![EscrituraViewModel menos de 5 palabras no se envía](capturas/tests/casos/test_vms_test__14.png)

✅ 15. EscrituraViewModel texto con un error → puntaje 0.8 y se registra

![EscrituraViewModel texto con un error → puntaje 0.8 y se registra](capturas/tests/casos/test_vms_test__15.png)

✅ 16. EscrituraViewModel puntajeDe

![EscrituraViewModel puntajeDe](capturas/tests/casos/test_vms_test__16.png)

✅ 17. ConversacionViewModel inicia con un saludo del tutor, una sola vez

![ConversacionViewModel inicia con un saludo del tutor, una sola vez](capturas/tests/casos/test_vms_test__17.png)

✅ 18. ConversacionViewModel turno completo: mensajes, correcciones, voz y progreso

![ConversacionViewModel turno completo: mensajes, correcciones, voz y progreso](capturas/tests/casos/test_vms_test__18.png)

✅ 19. ConversacionViewModel sin autoVoz el tutor no habla

![ConversacionViewModel sin autoVoz el tutor no habla](capturas/tests/casos/test_vms_test__19.png)

✅ 20. ConversacionViewModel si el tutor falla: mensaje genérico, historial sin duplicar roles y texto recuperable

![ConversacionViewModel si el tutor falla: mensaje genérico, historial sin duplicar roles y texto recuperable](capturas/tests/casos/test_vms_test__20.png)

✅ 21. ConversacionViewModel mensajes vacíos o enormes se rechazan sin llamar al tutor

![ConversacionViewModel mensajes vacíos o enormes se rechazan sin llamar al tutor](capturas/tests/casos/test_vms_test__21.png)

✅ 22. ConversacionViewModel dictar: reconoce la voz y la envía

![ConversacionViewModel dictar: reconoce la voz y la envía](capturas/tests/casos/test_vms_test__22.png)

✅ 23. ConversacionViewModel puntajeTurno

![ConversacionViewModel puntajeTurno](capturas/tests/casos/test_vms_test__23.png)

✅ 24. AprendizajeViewModel y persistencia guarda y recupera progreso y tarjetas

![AprendizajeViewModel y persistencia guarda y recupera progreso y tarjetas](capturas/tests/casos/test_vms_test__24.png)

✅ 25. AprendizajeViewModel y persistencia un fallo al guardar no interrumpe la práctica

![AprendizajeViewModel y persistencia un fallo al guardar no interrumpe la práctica](capturas/tests/casos/test_vms_test__25.png)

✅ 26. AprendizajeViewModel y persistencia plan de 20 minutos

![AprendizajeViewModel y persistencia plan de 20 minutos](capturas/tests/casos/test_vms_test__26.png)

✅ 27. RepasoViewModel hay que ver la respuesta antes de calificar

![RepasoViewModel hay que ver la respuesta antes de calificar](capturas/tests/casos/test_vms_test__27.png)

✅ 28. RepasoViewModel calificar bien la saca de la cola y la aleja

![RepasoViewModel calificar bien la saca de la cola y la aleja](capturas/tests/casos/test_vms_test__28.png)

✅ 29. RepasoViewModel "otra vez" la vuelve a poner al final de la cola

![RepasoViewModel "otra vez" la vuelve a poner al final de la cola](capturas/tests/casos/test_vms_test__29.png)

<!-- capturas-tests:fin -->
