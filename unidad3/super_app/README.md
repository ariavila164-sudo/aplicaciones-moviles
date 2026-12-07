# super_app

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

### `test/dominio_test.dart`

✅ 30 casos en verde.

✅ 1. dinero y fechas formatearPesos

![dinero y fechas formatearPesos](capturas/tests/casos/test_dominio_test__01.png)

✅ 2. dinero y fechas porcentaje redondea al más cercano

![dinero y fechas porcentaje redondea al más cercano](capturas/tests/casos/test_dominio_test__02.png)

✅ 3. dinero y fechas lunesDe: toda la semana apunta al mismo lunes

![dinero y fechas lunesDe: toda la semana apunta al mismo lunes](capturas/tests/casos/test_dominio_test__03.png)

✅ 4. dinero y fechas masDias cruza de mes

![dinero y fechas masDias cruza de mes](capturas/tests/casos/test_dominio_test__04.png)

✅ 5. Monedero (libro de movimientos) el saldo es la suma de los movimientos

![Monedero (libro de movimientos) el saldo es la suma de los movimientos](capturas/tests/casos/test_dominio_test__05.png)

✅ 6. Monedero (libro de movimientos) no se puede pagar más de lo que hay

![Monedero (libro de movimientos) no se puede pagar más de lo que hay](capturas/tests/casos/test_dominio_test__06.png)

✅ 7. Monedero (libro de movimientos) montos inválidos y tope por operación

![Monedero (libro de movimientos) montos inválidos y tope por operación](capturas/tests/casos/test_dominio_test__07.png)

✅ 8. Monedero (libro de movimientos) transferir mueve el dinero y la suma total NO cambia

![Monedero (libro de movimientos) transferir mueve el dinero y la suma total NO cambia](capturas/tests/casos/test_dominio_test__08.png)

✅ 9. Monedero (libro de movimientos) transferir es TODO o NADA: si falla, no queda rastro

![Monedero (libro de movimientos) transferir es TODO o NADA: si falla, no queda rastro](capturas/tests/casos/test_dominio_test__09.png)

✅ 10. Monedero (libro de movimientos) no se puede transferir a uno mismo ni a una cuenta inexistente

![Monedero (libro de movimientos) no se puede transferir a uno mismo ni a una cuenta inexistente](capturas/tests/casos/test_dominio_test__10.png)

✅ 11. Monedero (libro de movimientos) IDEMPOTENCIA: repetir la misma clave no cobra dos veces

![Monedero (libro de movimientos) IDEMPOTENCIA: repetir la misma clave no cobra dos veces](capturas/tests/casos/test_dominio_test__11.png)

✅ 12. Monedero (libro de movimientos) límite diario de salidas y se renueva al día siguiente

![Monedero (libro de movimientos) límite diario de salidas y se renueva al día siguiente](capturas/tests/casos/test_dominio_test__12.png)

✅ 13. Monedero (libro de movimientos) las cuentas de la plataforma no tienen tope diario

![Monedero (libro de movimientos) las cuentas de la plataforma no tienen tope diario](capturas/tests/casos/test_dominio_test__13.png)

✅ 14. Monedero (libro de movimientos) el reembolso devuelve dinero y valida el monto

![Monedero (libro de movimientos) el reembolso devuelve dinero y valida el monto](capturas/tests/casos/test_dominio_test__14.png)

✅ 15. Bus de eventos cada suscriptor recibe solo el TIPO que pidió

![Bus de eventos cada suscriptor recibe solo el TIPO que pidió](capturas/tests/casos/test_dominio_test__15.png)

✅ 16. Bus de eventos un suscriptor que falla no impide que los demás reciban el evento

![Bus de eventos un suscriptor que falla no impide que los demás reciban el evento](capturas/tests/casos/test_dominio_test__16.png)

✅ 17. Bus de eventos Ids genera identificadores únicos y legibles

![Bus de eventos Ids genera identificadores únicos y legibles](capturas/tests/casos/test_dominio_test__17.png)

✅ 18. Bus de eventos recibir dinero no cuenta como uso; enviar mensajes sí

![Bus de eventos recibir dinero no cuenta como uso; enviar mensajes sí](capturas/tests/casos/test_dominio_test__18.png)

✅ 19. Mensajería valida mensajes vacíos, enormes, a uno mismo y a "sistema"

![Mensajería valida mensajes vacíos, enormes, a uno mismo y a "sistema"](capturas/tests/casos/test_dominio_test__19.png)

✅ 20. Mensajería conversación en orden, no leídos y marcarLeidos

![Mensajería conversación en orden, no leídos y marcarLeidos](capturas/tests/casos/test_dominio_test__20.png)

✅ 21. Mensajería resumenes: el chat más reciente va primero y cuenta no leídos

![Mensajería resumenes: el chat más reciente va primero y cuenta no leídos](capturas/tests/casos/test_dominio_test__21.png)

✅ 22. Mensajería mensajes de la plataforma no cuentan como uso

![Mensajería mensajes de la plataforma no cuentan como uso](capturas/tests/casos/test_dominio_test__22.png)

✅ 23. Mensajería dinero en el chat: transfiere, deja mensaje, notifica y cuenta como 2 servicios

![Mensajería dinero en el chat: transfiere, deja mensaje, notifica y cuenta como 2 servicios](capturas/tests/casos/test_dominio_test__23.png)

✅ 24. Mensajería si falta saldo, no se envía ni el dinero ni el mensaje

![Mensajería si falta saldo, no se envía ni el dinero ni el mensaje](capturas/tests/casos/test_dominio_test__24.png)

✅ 25. Mini-apps, permisos y kill switch no se puede registrar dos veces la misma mini-app

![Mini-apps, permisos y kill switch no se puede registrar dos veces la misma mini-app](capturas/tests/casos/test_dominio_test__25.png)

✅ 26. Mini-apps, permisos y kill switch una mini-app de tercero (solo identidad) no toca dinero ni chats

![Mini-apps, permisos y kill switch una mini-app de tercero (solo identidad) no toca dinero ni chats](capturas/tests/casos/test_dominio_test__26.png)

✅ 27. Mini-apps, permisos y kill switch el chat puede enviar dinero pero NO leer el saldo (menor privilegio)

![Mini-apps, permisos y kill switch el chat puede enviar dinero pero NO leer el saldo (menor privilegio)](capturas/tests/casos/test_dominio_test__27.png)

✅ 28. Mini-apps, permisos y kill switch la API está ligada a UN usuario: no puede actuar como otra persona

![Mini-apps, permisos y kill switch la API está ligada a UN usuario: no puede actuar como otra persona](capturas/tests/casos/test_dominio_test__28.png)

✅ 29. Mini-apps, permisos y kill switch kill switch: apagar una mini-app la oculta y bloquea sus llamadas

![Mini-apps, permisos y kill switch kill switch: apagar una mini-app la oculta y bloquea sus llamadas](capturas/tests/casos/test_dominio_test__29.png)

✅ 30. Mini-apps, permisos y kill switch una mini-app no puede operar sobre viajes de otra persona

![Mini-apps, permisos y kill switch una mini-app no puede operar sobre viajes de otra persona](capturas/tests/casos/test_dominio_test__30.png)

### `test/retencion_test.dart`

✅ 31 casos en verde.

✅ 1. Lealtad: puntos por gasto 1 punto por cada $10 en compras y viajes

![Lealtad: puntos por gasto 1 punto por cada $10 en compras y viajes](capturas/tests/casos/test_retencion_test__01.png)

✅ 2. Lealtad: puntos por gasto un evento repetido NO premia dos veces (idempotencia por id)

![Lealtad: puntos por gasto un evento repetido NO premia dos veces (idempotencia por id)](capturas/tests/casos/test_retencion_test__02.png)

✅ 3. Lealtad: puntos por gasto mensajes y pagos entre personas no dan puntos por gasto

![Lealtad: puntos por gasto mensajes y pagos entre personas no dan puntos por gasto](capturas/tests/casos/test_retencion_test__03.png)

✅ 4. Lealtad: puntos por gasto recibir dinero es pasivo: ni puntos ni racha

![Lealtad: puntos por gasto recibir dinero es pasivo: ni puntos ni racha](capturas/tests/casos/test_retencion_test__04.png)

✅ 5. Lealtad: niveles Bronce → Plata en 500 y → Oro en 2000

![Lealtad: niveles Bronce → Plata en 500 y → Oro en 2000](capturas/tests/casos/test_retencion_test__05.png)

✅ 6. Lealtad: niveles Plata gana 125% de puntos por gasto

![Lealtad: niveles Plata gana 125% de puntos por gasto](capturas/tests/casos/test_retencion_test__06.png)

✅ 7. Lealtad: bono semanal por variedad de servicios 2 → +50, 3 → +100, 4 → +200 (una vez por escalón y por semana)

![Lealtad: bono semanal por variedad de servicios 2 → +50, 3 → +100, 4 → +200 (una vez por escalón y por semana)](capturas/tests/casos/test_retencion_test__07.png)

✅ 8. Lealtad: bono semanal por variedad de servicios repetir el mismo servicio no vuelve a dar bono

![Lealtad: bono semanal por variedad de servicios repetir el mismo servicio no vuelve a dar bono](capturas/tests/casos/test_retencion_test__08.png)

✅ 9. Lealtad: bono semanal por variedad de servicios la semana siguiente el bono se puede ganar de nuevo

![Lealtad: bono semanal por variedad de servicios la semana siguiente el bono se puede ganar de nuevo](capturas/tests/casos/test_retencion_test__09.png)

✅ 10. Lealtad: bono semanal por variedad de servicios domingo y lunes siguiente son semanas distintas

![Lealtad: bono semanal por variedad de servicios domingo y lunes siguiente son semanas distintas](capturas/tests/casos/test_retencion_test__10.png)

✅ 11. Lealtad: racha 7 días seguidos dan +70

![Lealtad: racha 7 días seguidos dan +70](capturas/tests/casos/test_retencion_test__11.png)

✅ 12. Lealtad: racha varios eventos el mismo día no inflan la racha

![Lealtad: racha varios eventos el mismo día no inflan la racha](capturas/tests/casos/test_retencion_test__12.png)

✅ 13. Lealtad: racha saltarse un día reinicia la racha a 1

![Lealtad: racha saltarse un día reinicia la racha a 1](capturas/tests/casos/test_retencion_test__13.png)

✅ 14. Lealtad: racha un evento atrasado (día anterior) no rompe la racha

![Lealtad: racha un evento atrasado (día anterior) no rompe la racha](capturas/tests/casos/test_retencion_test__14.png)

✅ 15. Lealtad: canje 100 puntos = $10 de saldo

![Lealtad: canje 100 puntos = $10 de saldo](capturas/tests/casos/test_retencion_test__15.png)

✅ 16. Lealtad: canje solo múltiplos de 100 y sin pasarse de los puntos

![Lealtad: canje solo múltiplos de 100 y sin pasarse de los puntos](capturas/tests/casos/test_retencion_test__16.png)

✅ 17. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) DAU, WAU y MAU

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) DAU, WAU y MAU](capturas/tests/casos/test_retencion_test__17.png)

✅ 18. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) stickiness = DAU / MAU

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) stickiness = DAU / MAU](capturas/tests/casos/test_retencion_test__18.png)

✅ 19. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) cohortes: quién llegó por primera vez cada día

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) cohortes: quién llegó por primera vez cada día](capturas/tests/casos/test_retencion_test__19.png)

✅ 20. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) retención D1 y D7 por cohorte

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) retención D1 y D7 por cohorte](capturas/tests/casos/test_retencion_test__20.png)

✅ 21. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) servicios por usuario y % multiservicio

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) servicios por usuario y % multiservicio](capturas/tests/casos/test_retencion_test__21.png)

✅ 22. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) semana 2 según servicios usados en la semana 1 (correlación, no causa)

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) semana 2 según servicios usados en la semana 1 (correlación, no causa)](capturas/tests/casos/test_retencion_test__22.png)

✅ 23. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) el registro de eventos ignora lo pasivo

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) el registro de eventos ignora lo pasivo](capturas/tests/casos/test_retencion_test__23.png)

✅ 24. Notificaciones éticas tope de 2 promociones al día y se renueva al siguiente

![Notificaciones éticas tope de 2 promociones al día y se renueva al siguiente](capturas/tests/casos/test_retencion_test__24.png)

✅ 25. Notificaciones éticas horario de silencio de 10 pm a 8 am para promociones

![Notificaciones éticas horario de silencio de 10 pm a 8 am para promociones](capturas/tests/casos/test_retencion_test__25.png)

✅ 26. Notificaciones éticas las transaccionales (te llegó dinero) pasan siempre

![Notificaciones éticas las transaccionales (te llegó dinero) pasan siempre](capturas/tests/casos/test_retencion_test__26.png)

✅ 27. Notificaciones éticas quien desactiva las promociones no recibe ninguna

![Notificaciones éticas quien desactiva las promociones no recibe ninguna](capturas/tests/casos/test_retencion_test__27.png)

✅ 28. Notificaciones éticas el tope es POR persona

![Notificaciones éticas el tope es POR persona](capturas/tests/casos/test_retencion_test__28.png)

✅ 29. Sugerencias según la hora propone primero un servicio distinto que aún no usa

![Sugerencias según la hora propone primero un servicio distinto que aún no usa](capturas/tests/casos/test_retencion_test__29.png)

✅ 30. Sugerencias salta los que ya usa

![Sugerencias salta los que ya usa](capturas/tests/casos/test_retencion_test__30.png)

✅ 31. Sugerencias si usa todos, propone el menos usado

![Sugerencias si usa todos, propone el menos usado](capturas/tests/casos/test_retencion_test__31.png)

### `test/servicios_test.dart`

✅ 21 casos en verde.

✅ 1. Comercio compra: cobra, reparte la comisión del 5% y descuenta inventario

![Comercio compra: cobra, reparte la comisión del 5% y descuenta inventario](capturas/tests/casos/test_servicios_test__01.png)

✅ 2. Comercio INVARIANTE: la suma de todo el dinero del sistema no cambia con una compra

![Comercio INVARIANTE: la suma de todo el dinero del sistema no cambia con una compra](capturas/tests/casos/test_servicios_test__02.png)

✅ 3. Comercio IDEMPOTENCIA: un doble toque no compra dos veces

![Comercio IDEMPOTENCIA: un doble toque no compra dos veces](capturas/tests/casos/test_servicios_test__03.png)

✅ 4. Comercio sin saldo: no hay pedido, ni cobro, ni cambio de inventario

![Comercio sin saldo: no hay pedido, ni cobro, ni cambio de inventario](capturas/tests/casos/test_servicios_test__04.png)

✅ 5. Comercio validaciones del pedido

![Comercio validaciones del pedido](capturas/tests/casos/test_servicios_test__05.png)

✅ 6. Comercio existencias insuficientes

![Comercio existencias insuficientes](capturas/tests/casos/test_servicios_test__06.png)

✅ 7. Comercio la compra genera puntos y avisos a comprador y vendedor

![Comercio la compra genera puntos y avisos a comprador y vendedor](capturas/tests/casos/test_servicios_test__07.png)

✅ 8. Transporte Haversine: un grado de longitud en el ecuador ≈ 111.195 km

![Transporte Haversine: un grado de longitud en el ecuador ≈ 111.195 km](capturas/tests/casos/test_servicios_test__08.png)

✅ 9. Transporte distancia cero y simetría

![Transporte distancia cero y simetría](capturas/tests/casos/test_servicios_test__09.png)

✅ 10. Transporte tarifa: base + km + minutos

![Transporte tarifa: base + km + minutos](capturas/tests/casos/test_servicios_test__10.png)

✅ 11. Transporte tarifa dinámica con tope de 2.0 y piso de 1.0

![Transporte tarifa dinámica con tope de 2.0 y piso de 1.0](capturas/tests/casos/test_servicios_test__11.png)

✅ 12. Transporte viaje muy corto paga el mínimo

![Transporte viaje muy corto paga el mínimo](capturas/tests/casos/test_servicios_test__12.png)

✅ 13. Transporte minutos estimados a 25 km/h, redondeando hacia arriba

![Transporte minutos estimados a 25 km/h, redondeando hacia arriba](capturas/tests/casos/test_servicios_test__13.png)

✅ 14. Transporte estimar usa la distancia real

![Transporte estimar usa la distancia real](capturas/tests/casos/test_servicios_test__14.png)

✅ 15. Transporte solicitar exige saldo para el estimado

![Transporte solicitar exige saldo para el estimado](capturas/tests/casos/test_servicios_test__15.png)

✅ 16. Transporte viaje completo: cobra la tarifa REAL y paga al conductor menos 20%

![Transporte viaje completo: cobra la tarifa REAL y paga al conductor menos 20%](capturas/tests/casos/test_servicios_test__16.png)

✅ 17. Transporte transiciones ilegales lanzan error y no cambian nada

![Transporte transiciones ilegales lanzan error y no cambian nada](capturas/tests/casos/test_servicios_test__17.png)

✅ 18. Transporte cancelar antes de que acepten es gratis

![Transporte cancelar antes de que acepten es gratis](capturas/tests/casos/test_servicios_test__18.png)

✅ 19. Transporte cancelar después de aceptar cobra $15 al pasajero para el conductor

![Transporte cancelar después de aceptar cobra $15 al pasajero para el conductor](capturas/tests/casos/test_servicios_test__19.png)

✅ 20. Transporte la cancelación cobra solo lo que haya si el saldo es menor a $15

![Transporte la cancelación cobra solo lo que haya si el saldo es menor a $15](capturas/tests/casos/test_servicios_test__20.png)

✅ 21. Integración entre servicios (la gracia de una SuperApp) un día de uso: chat + dinero + compra + viaje suman puntos y variedad

![Integración entre servicios (la gracia de una SuperApp) un día de uso: chat + dinero + compra + viaje suman puntos y variedad](capturas/tests/casos/test_servicios_test__21.png)

### `test/vms_test.dart`

✅ 22 casos en verde.

✅ 1. InicioViewModel muestra saldo, puntos, nivel y no leídos

![InicioViewModel muestra saldo, puntos, nivel y no leídos](capturas/tests/casos/test_vms_test__01.png)

✅ 2. InicioViewModel la sugerencia cambia cuando el usuario ya usó el servicio

![InicioViewModel la sugerencia cambia cuando el usuario ya usó el servicio](capturas/tests/casos/test_vms_test__02.png)

✅ 3. InicioViewModel cambiar de usuario avisa a la pantalla

![InicioViewModel cambiar de usuario avisa a la pantalla](capturas/tests/casos/test_vms_test__03.png)

✅ 4. InicioViewModel canjearTodo convierte los puntos canjeables en saldo

![InicioViewModel canjearTodo convierte los puntos canjeables en saldo](capturas/tests/casos/test_vms_test__04.png)

✅ 5. InicioViewModel el kill switch quita la mini-app de la lista

![InicioViewModel el kill switch quita la mini-app de la lista](capturas/tests/casos/test_vms_test__05.png)

✅ 6. MonederoViewModel enviar dinero funciona y avisa para refrescar el inicio

![MonederoViewModel enviar dinero funciona y avisa para refrescar el inicio](capturas/tests/casos/test_vms_test__06.png)

✅ 7. MonederoViewModel un error del negocio se muestra con su mensaje claro

![MonederoViewModel un error del negocio se muestra con su mensaje claro](capturas/tests/casos/test_vms_test__07.png)

✅ 8. MonederoViewModel un error inesperado no revela detalles

![MonederoViewModel un error inesperado no revela detalles](capturas/tests/casos/test_vms_test__08.png)

✅ 9. ChatViewModel abrir marca como leídos y enviar agrega el mensaje

![ChatViewModel abrir marca como leídos y enviar agrega el mensaje](capturas/tests/casos/test_vms_test__09.png)

✅ 10. ChatViewModel mensaje vacío muestra aviso y no se envía

![ChatViewModel mensaje vacío muestra aviso y no se envía](capturas/tests/casos/test_vms_test__10.png)

✅ 11. ChatViewModel enviar dinero desde el chat

![ChatViewModel enviar dinero desde el chat](capturas/tests/casos/test_vms_test__11.png)

✅ 12. TiendaViewModel arma el carrito, calcula el total y compra

![TiendaViewModel arma el carrito, calcula el total y compra](capturas/tests/casos/test_vms_test__12.png)

✅ 13. TiendaViewModel quitar cantidades elimina la línea

![TiendaViewModel quitar cantidades elimina la línea](capturas/tests/casos/test_vms_test__13.png)

✅ 14. TiendaViewModel sin saldo: error claro y el carrito se conserva

![TiendaViewModel sin saldo: error claro y el carrito se conserva](capturas/tests/casos/test_vms_test__14.png)

✅ 15. TiendaViewModel volver limpia la selección

![TiendaViewModel volver limpia la selección](capturas/tests/casos/test_vms_test__15.png)

✅ 16. ViajesViewModel recorrido completo: pedir, aceptar, iniciar, llegar y pagar

![ViajesViewModel recorrido completo: pedir, aceptar, iniciar, llegar y pagar](capturas/tests/casos/test_vms_test__16.png)

✅ 17. ViajesViewModel origen igual a destino no se puede pedir

![ViajesViewModel origen igual a destino no se puede pedir](capturas/tests/casos/test_vms_test__17.png)

✅ 18. ViajesViewModel una acción fuera de orden muestra un mensaje claro

![ViajesViewModel una acción fuera de orden muestra un mensaje claro](capturas/tests/casos/test_vms_test__18.png)

✅ 19. ViajesViewModel con el kill switch apagado, pedir un viaje falla con un aviso amable

![ViajesViewModel con el kill switch apagado, pedir un viaje falla con un aviso amable](capturas/tests/casos/test_vms_test__19.png)

✅ 20. MetricasViewModel (datos sintéticos con semilla) es reproducible: misma semilla, mismos números

![MetricasViewModel (datos sintéticos con semilla) es reproducible: misma semilla, mismos números](capturas/tests/casos/test_vms_test__20.png)

✅ 21. MetricasViewModel (datos sintéticos con semilla) coherencia: DAU ≤ WAU ≤ MAU y las tasas están entre 0 y 1

![MetricasViewModel (datos sintéticos con semilla) coherencia: DAU ≤ WAU ≤ MAU y las tasas están entre 0 y 1](capturas/tests/casos/test_vms_test__21.png)

✅ 22. MetricasViewModel (datos sintéticos con semilla) la retención baja con los días: D1 ≥ D7 (los usuarios se van yendo)

![MetricasViewModel (datos sintéticos con semilla) la retención baja con los días: D1 ≥ D7 (los usuarios se van yendo)](capturas/tests/casos/test_vms_test__22.png)

<!-- capturas-tests:fin -->
