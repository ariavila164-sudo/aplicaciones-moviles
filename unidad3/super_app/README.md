# super_app

A new Flutter project.

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

Cada imagen recorta la salida real de **ese caso** de la ejecución completa del archivo:
`flutter test <archivo> --reporter expanded` (o `node --test` para el proxy).
Se muestran todos los casos, uno por uno, incluidos los fallos.

### `test/dominio_test.dart`

✅ 30 casos en verde.

<details><summary>✅ 1. dinero y fechas formatearPesos</summary>

![dinero y fechas formatearPesos](capturas/tests/casos/test_dominio_test__01.png)

</details>

<details><summary>✅ 2. dinero y fechas porcentaje redondea al más cercano</summary>

![dinero y fechas porcentaje redondea al más cercano](capturas/tests/casos/test_dominio_test__02.png)

</details>

<details><summary>✅ 3. dinero y fechas lunesDe: toda la semana apunta al mismo lunes</summary>

![dinero y fechas lunesDe: toda la semana apunta al mismo lunes](capturas/tests/casos/test_dominio_test__03.png)

</details>

<details><summary>✅ 4. dinero y fechas masDias cruza de mes</summary>

![dinero y fechas masDias cruza de mes](capturas/tests/casos/test_dominio_test__04.png)

</details>

<details><summary>✅ 5. Monedero (libro de movimientos) el saldo es la suma de los movimientos</summary>

![Monedero (libro de movimientos) el saldo es la suma de los movimientos](capturas/tests/casos/test_dominio_test__05.png)

</details>

<details><summary>✅ 6. Monedero (libro de movimientos) no se puede pagar más de lo que hay</summary>

![Monedero (libro de movimientos) no se puede pagar más de lo que hay](capturas/tests/casos/test_dominio_test__06.png)

</details>

<details><summary>✅ 7. Monedero (libro de movimientos) montos inválidos y tope por operación</summary>

![Monedero (libro de movimientos) montos inválidos y tope por operación](capturas/tests/casos/test_dominio_test__07.png)

</details>

<details><summary>✅ 8. Monedero (libro de movimientos) transferir mueve el dinero y la suma total NO cambia</summary>

![Monedero (libro de movimientos) transferir mueve el dinero y la suma total NO cambia](capturas/tests/casos/test_dominio_test__08.png)

</details>

<details><summary>✅ 9. Monedero (libro de movimientos) transferir es TODO o NADA: si falla, no queda rastro</summary>

![Monedero (libro de movimientos) transferir es TODO o NADA: si falla, no queda rastro](capturas/tests/casos/test_dominio_test__09.png)

</details>

<details><summary>✅ 10. Monedero (libro de movimientos) no se puede transferir a uno mismo ni a una cuenta inexistente</summary>

![Monedero (libro de movimientos) no se puede transferir a uno mismo ni a una cuenta inexistente](capturas/tests/casos/test_dominio_test__10.png)

</details>

<details><summary>✅ 11. Monedero (libro de movimientos) IDEMPOTENCIA: repetir la misma clave no cobra dos veces</summary>

![Monedero (libro de movimientos) IDEMPOTENCIA: repetir la misma clave no cobra dos veces](capturas/tests/casos/test_dominio_test__11.png)

</details>

<details><summary>✅ 12. Monedero (libro de movimientos) límite diario de salidas y se renueva al día siguiente</summary>

![Monedero (libro de movimientos) límite diario de salidas y se renueva al día siguiente](capturas/tests/casos/test_dominio_test__12.png)

</details>

<details><summary>✅ 13. Monedero (libro de movimientos) las cuentas de la plataforma no tienen tope diario</summary>

![Monedero (libro de movimientos) las cuentas de la plataforma no tienen tope diario](capturas/tests/casos/test_dominio_test__13.png)

</details>

<details><summary>✅ 14. Monedero (libro de movimientos) el reembolso devuelve dinero y valida el monto</summary>

![Monedero (libro de movimientos) el reembolso devuelve dinero y valida el monto](capturas/tests/casos/test_dominio_test__14.png)

</details>

<details><summary>✅ 15. Bus de eventos cada suscriptor recibe solo el TIPO que pidió</summary>

![Bus de eventos cada suscriptor recibe solo el TIPO que pidió](capturas/tests/casos/test_dominio_test__15.png)

</details>

<details><summary>✅ 16. Bus de eventos un suscriptor que falla no impide que los demás reciban el evento</summary>

![Bus de eventos un suscriptor que falla no impide que los demás reciban el evento](capturas/tests/casos/test_dominio_test__16.png)

</details>

<details><summary>✅ 17. Bus de eventos Ids genera identificadores únicos y legibles</summary>

![Bus de eventos Ids genera identificadores únicos y legibles](capturas/tests/casos/test_dominio_test__17.png)

</details>

<details><summary>✅ 18. Bus de eventos recibir dinero no cuenta como uso; enviar mensajes sí</summary>

![Bus de eventos recibir dinero no cuenta como uso; enviar mensajes sí](capturas/tests/casos/test_dominio_test__18.png)

</details>

<details><summary>✅ 19. Mensajería valida mensajes vacíos, enormes, a uno mismo y a "sistema"</summary>

![Mensajería valida mensajes vacíos, enormes, a uno mismo y a "sistema"](capturas/tests/casos/test_dominio_test__19.png)

</details>

<details><summary>✅ 20. Mensajería conversación en orden, no leídos y marcarLeidos</summary>

![Mensajería conversación en orden, no leídos y marcarLeidos](capturas/tests/casos/test_dominio_test__20.png)

</details>

<details><summary>✅ 21. Mensajería resumenes: el chat más reciente va primero y cuenta no leídos</summary>

![Mensajería resumenes: el chat más reciente va primero y cuenta no leídos](capturas/tests/casos/test_dominio_test__21.png)

</details>

<details><summary>✅ 22. Mensajería mensajes de la plataforma no cuentan como uso</summary>

![Mensajería mensajes de la plataforma no cuentan como uso](capturas/tests/casos/test_dominio_test__22.png)

</details>

<details><summary>✅ 23. Mensajería dinero en el chat: transfiere, deja mensaje, notifica y cuenta como 2 servicios</summary>

![Mensajería dinero en el chat: transfiere, deja mensaje, notifica y cuenta como 2 servicios](capturas/tests/casos/test_dominio_test__23.png)

</details>

<details><summary>✅ 24. Mensajería si falta saldo, no se envía ni el dinero ni el mensaje</summary>

![Mensajería si falta saldo, no se envía ni el dinero ni el mensaje](capturas/tests/casos/test_dominio_test__24.png)

</details>

<details><summary>✅ 25. Mini-apps, permisos y kill switch no se puede registrar dos veces la misma mini-app</summary>

![Mini-apps, permisos y kill switch no se puede registrar dos veces la misma mini-app](capturas/tests/casos/test_dominio_test__25.png)

</details>

<details><summary>✅ 26. Mini-apps, permisos y kill switch una mini-app de tercero (solo identidad) no toca dinero ni chats</summary>

![Mini-apps, permisos y kill switch una mini-app de tercero (solo identidad) no toca dinero ni chats](capturas/tests/casos/test_dominio_test__26.png)

</details>

<details><summary>✅ 27. Mini-apps, permisos y kill switch el chat puede enviar dinero pero NO leer el saldo (menor privilegio)</summary>

![Mini-apps, permisos y kill switch el chat puede enviar dinero pero NO leer el saldo (menor privilegio)](capturas/tests/casos/test_dominio_test__27.png)

</details>

<details><summary>✅ 28. Mini-apps, permisos y kill switch la API está ligada a UN usuario: no puede actuar como otra persona</summary>

![Mini-apps, permisos y kill switch la API está ligada a UN usuario: no puede actuar como otra persona](capturas/tests/casos/test_dominio_test__28.png)

</details>

<details><summary>✅ 29. Mini-apps, permisos y kill switch kill switch: apagar una mini-app la oculta y bloquea sus llamadas</summary>

![Mini-apps, permisos y kill switch kill switch: apagar una mini-app la oculta y bloquea sus llamadas](capturas/tests/casos/test_dominio_test__29.png)

</details>

<details><summary>✅ 30. Mini-apps, permisos y kill switch una mini-app no puede operar sobre viajes de otra persona</summary>

![Mini-apps, permisos y kill switch una mini-app no puede operar sobre viajes de otra persona](capturas/tests/casos/test_dominio_test__30.png)

</details>

### `test/retencion_test.dart`

✅ 31 casos en verde.

<details><summary>✅ 1. Lealtad: puntos por gasto 1 punto por cada $10 en compras y viajes</summary>

![Lealtad: puntos por gasto 1 punto por cada $10 en compras y viajes](capturas/tests/casos/test_retencion_test__01.png)

</details>

<details><summary>✅ 2. Lealtad: puntos por gasto un evento repetido NO premia dos veces (idempotencia por id)</summary>

![Lealtad: puntos por gasto un evento repetido NO premia dos veces (idempotencia por id)](capturas/tests/casos/test_retencion_test__02.png)

</details>

<details><summary>✅ 3. Lealtad: puntos por gasto mensajes y pagos entre personas no dan puntos por gasto</summary>

![Lealtad: puntos por gasto mensajes y pagos entre personas no dan puntos por gasto](capturas/tests/casos/test_retencion_test__03.png)

</details>

<details><summary>✅ 4. Lealtad: puntos por gasto recibir dinero es pasivo: ni puntos ni racha</summary>

![Lealtad: puntos por gasto recibir dinero es pasivo: ni puntos ni racha](capturas/tests/casos/test_retencion_test__04.png)

</details>

<details><summary>✅ 5. Lealtad: niveles Bronce → Plata en 500 y → Oro en 2000</summary>

![Lealtad: niveles Bronce → Plata en 500 y → Oro en 2000](capturas/tests/casos/test_retencion_test__05.png)

</details>

<details><summary>✅ 6. Lealtad: niveles Plata gana 125% de puntos por gasto</summary>

![Lealtad: niveles Plata gana 125% de puntos por gasto](capturas/tests/casos/test_retencion_test__06.png)

</details>

<details><summary>✅ 7. Lealtad: bono semanal por variedad de servicios 2 → +50, 3 → +100, 4 → +200 (una vez por escalón y por semana)</summary>

![Lealtad: bono semanal por variedad de servicios 2 → +50, 3 → +100, 4 → +200 (una vez por escalón y por semana)](capturas/tests/casos/test_retencion_test__07.png)

</details>

<details><summary>✅ 8. Lealtad: bono semanal por variedad de servicios repetir el mismo servicio no vuelve a dar bono</summary>

![Lealtad: bono semanal por variedad de servicios repetir el mismo servicio no vuelve a dar bono](capturas/tests/casos/test_retencion_test__08.png)

</details>

<details><summary>✅ 9. Lealtad: bono semanal por variedad de servicios la semana siguiente el bono se puede ganar de nuevo</summary>

![Lealtad: bono semanal por variedad de servicios la semana siguiente el bono se puede ganar de nuevo](capturas/tests/casos/test_retencion_test__09.png)

</details>

<details><summary>✅ 10. Lealtad: bono semanal por variedad de servicios domingo y lunes siguiente son semanas distintas</summary>

![Lealtad: bono semanal por variedad de servicios domingo y lunes siguiente son semanas distintas](capturas/tests/casos/test_retencion_test__10.png)

</details>

<details><summary>✅ 11. Lealtad: racha 7 días seguidos dan +70</summary>

![Lealtad: racha 7 días seguidos dan +70](capturas/tests/casos/test_retencion_test__11.png)

</details>

<details><summary>✅ 12. Lealtad: racha varios eventos el mismo día no inflan la racha</summary>

![Lealtad: racha varios eventos el mismo día no inflan la racha](capturas/tests/casos/test_retencion_test__12.png)

</details>

<details><summary>✅ 13. Lealtad: racha saltarse un día reinicia la racha a 1</summary>

![Lealtad: racha saltarse un día reinicia la racha a 1](capturas/tests/casos/test_retencion_test__13.png)

</details>

<details><summary>✅ 14. Lealtad: racha un evento atrasado (día anterior) no rompe la racha</summary>

![Lealtad: racha un evento atrasado (día anterior) no rompe la racha](capturas/tests/casos/test_retencion_test__14.png)

</details>

<details><summary>✅ 15. Lealtad: canje 100 puntos = $10 de saldo</summary>

![Lealtad: canje 100 puntos = $10 de saldo](capturas/tests/casos/test_retencion_test__15.png)

</details>

<details><summary>✅ 16. Lealtad: canje solo múltiplos de 100 y sin pasarse de los puntos</summary>

![Lealtad: canje solo múltiplos de 100 y sin pasarse de los puntos](capturas/tests/casos/test_retencion_test__16.png)

</details>

<details><summary>✅ 17. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) DAU, WAU y MAU</summary>

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) DAU, WAU y MAU](capturas/tests/casos/test_retencion_test__17.png)

</details>

<details><summary>✅ 18. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) stickiness = DAU / MAU</summary>

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) stickiness = DAU / MAU](capturas/tests/casos/test_retencion_test__18.png)

</details>

<details><summary>✅ 19. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) cohortes: quién llegó por primera vez cada día</summary>

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) cohortes: quién llegó por primera vez cada día](capturas/tests/casos/test_retencion_test__19.png)

</details>

<details><summary>✅ 20. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) retención D1 y D7 por cohorte</summary>

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) retención D1 y D7 por cohorte](capturas/tests/casos/test_retencion_test__20.png)

</details>

<details><summary>✅ 21. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) servicios por usuario y % multiservicio</summary>

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) servicios por usuario y % multiservicio](capturas/tests/casos/test_retencion_test__21.png)

</details>

<details><summary>✅ 22. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) semana 2 según servicios usados en la semana 1 (correlación, no causa)</summary>

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) semana 2 según servicios usados en la semana 1 (correlación, no causa)](capturas/tests/casos/test_retencion_test__22.png)

</details>

<details><summary>✅ 23. Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) el registro de eventos ignora lo pasivo</summary>

![Analítica de retención (datos hechos a mano, verificados con un cálculo independiente) el registro de eventos ignora lo pasivo](capturas/tests/casos/test_retencion_test__23.png)

</details>

<details><summary>✅ 24. Notificaciones éticas tope de 2 promociones al día y se renueva al siguiente</summary>

![Notificaciones éticas tope de 2 promociones al día y se renueva al siguiente](capturas/tests/casos/test_retencion_test__24.png)

</details>

<details><summary>✅ 25. Notificaciones éticas horario de silencio de 10 pm a 8 am para promociones</summary>

![Notificaciones éticas horario de silencio de 10 pm a 8 am para promociones](capturas/tests/casos/test_retencion_test__25.png)

</details>

<details><summary>✅ 26. Notificaciones éticas las transaccionales (te llegó dinero) pasan siempre</summary>

![Notificaciones éticas las transaccionales (te llegó dinero) pasan siempre](capturas/tests/casos/test_retencion_test__26.png)

</details>

<details><summary>✅ 27. Notificaciones éticas quien desactiva las promociones no recibe ninguna</summary>

![Notificaciones éticas quien desactiva las promociones no recibe ninguna](capturas/tests/casos/test_retencion_test__27.png)

</details>

<details><summary>✅ 28. Notificaciones éticas el tope es POR persona</summary>

![Notificaciones éticas el tope es POR persona](capturas/tests/casos/test_retencion_test__28.png)

</details>

<details><summary>✅ 29. Sugerencias según la hora propone primero un servicio distinto que aún no usa</summary>

![Sugerencias según la hora propone primero un servicio distinto que aún no usa](capturas/tests/casos/test_retencion_test__29.png)

</details>

<details><summary>✅ 30. Sugerencias salta los que ya usa</summary>

![Sugerencias salta los que ya usa](capturas/tests/casos/test_retencion_test__30.png)

</details>

<details><summary>✅ 31. Sugerencias si usa todos, propone el menos usado</summary>

![Sugerencias si usa todos, propone el menos usado](capturas/tests/casos/test_retencion_test__31.png)

</details>

### `test/servicios_test.dart`

✅ 21 casos en verde.

<details><summary>✅ 1. Comercio compra: cobra, reparte la comisión del 5% y descuenta inventario</summary>

![Comercio compra: cobra, reparte la comisión del 5% y descuenta inventario](capturas/tests/casos/test_servicios_test__01.png)

</details>

<details><summary>✅ 2. Comercio INVARIANTE: la suma de todo el dinero del sistema no cambia con una compra</summary>

![Comercio INVARIANTE: la suma de todo el dinero del sistema no cambia con una compra](capturas/tests/casos/test_servicios_test__02.png)

</details>

<details><summary>✅ 3. Comercio IDEMPOTENCIA: un doble toque no compra dos veces</summary>

![Comercio IDEMPOTENCIA: un doble toque no compra dos veces](capturas/tests/casos/test_servicios_test__03.png)

</details>

<details><summary>✅ 4. Comercio sin saldo: no hay pedido, ni cobro, ni cambio de inventario</summary>

![Comercio sin saldo: no hay pedido, ni cobro, ni cambio de inventario](capturas/tests/casos/test_servicios_test__04.png)

</details>

<details><summary>✅ 5. Comercio validaciones del pedido</summary>

![Comercio validaciones del pedido](capturas/tests/casos/test_servicios_test__05.png)

</details>

<details><summary>✅ 6. Comercio existencias insuficientes</summary>

![Comercio existencias insuficientes](capturas/tests/casos/test_servicios_test__06.png)

</details>

<details><summary>✅ 7. Comercio la compra genera puntos y avisos a comprador y vendedor</summary>

![Comercio la compra genera puntos y avisos a comprador y vendedor](capturas/tests/casos/test_servicios_test__07.png)

</details>

<details><summary>✅ 8. Transporte Haversine: un grado de longitud en el ecuador ≈ 111.195 km</summary>

![Transporte Haversine: un grado de longitud en el ecuador ≈ 111.195 km](capturas/tests/casos/test_servicios_test__08.png)

</details>

<details><summary>✅ 9. Transporte distancia cero y simetría</summary>

![Transporte distancia cero y simetría](capturas/tests/casos/test_servicios_test__09.png)

</details>

<details><summary>✅ 10. Transporte tarifa: base + km + minutos</summary>

![Transporte tarifa: base + km + minutos](capturas/tests/casos/test_servicios_test__10.png)

</details>

<details><summary>✅ 11. Transporte tarifa dinámica con tope de 2.0 y piso de 1.0</summary>

![Transporte tarifa dinámica con tope de 2.0 y piso de 1.0](capturas/tests/casos/test_servicios_test__11.png)

</details>

<details><summary>✅ 12. Transporte viaje muy corto paga el mínimo</summary>

![Transporte viaje muy corto paga el mínimo](capturas/tests/casos/test_servicios_test__12.png)

</details>

<details><summary>✅ 13. Transporte minutos estimados a 25 km/h, redondeando hacia arriba</summary>

![Transporte minutos estimados a 25 km/h, redondeando hacia arriba](capturas/tests/casos/test_servicios_test__13.png)

</details>

<details><summary>✅ 14. Transporte estimar usa la distancia real</summary>

![Transporte estimar usa la distancia real](capturas/tests/casos/test_servicios_test__14.png)

</details>

<details><summary>✅ 15. Transporte solicitar exige saldo para el estimado</summary>

![Transporte solicitar exige saldo para el estimado](capturas/tests/casos/test_servicios_test__15.png)

</details>

<details><summary>✅ 16. Transporte viaje completo: cobra la tarifa REAL y paga al conductor menos 20%</summary>

![Transporte viaje completo: cobra la tarifa REAL y paga al conductor menos 20%](capturas/tests/casos/test_servicios_test__16.png)

</details>

<details><summary>✅ 17. Transporte transiciones ilegales lanzan error y no cambian nada</summary>

![Transporte transiciones ilegales lanzan error y no cambian nada](capturas/tests/casos/test_servicios_test__17.png)

</details>

<details><summary>✅ 18. Transporte cancelar antes de que acepten es gratis</summary>

![Transporte cancelar antes de que acepten es gratis](capturas/tests/casos/test_servicios_test__18.png)

</details>

<details><summary>✅ 19. Transporte cancelar después de aceptar cobra $15 al pasajero para el conductor</summary>

![Transporte cancelar después de aceptar cobra $15 al pasajero para el conductor](capturas/tests/casos/test_servicios_test__19.png)

</details>

<details><summary>✅ 20. Transporte la cancelación cobra solo lo que haya si el saldo es menor a $15</summary>

![Transporte la cancelación cobra solo lo que haya si el saldo es menor a $15](capturas/tests/casos/test_servicios_test__20.png)

</details>

<details><summary>✅ 21. Integración entre servicios (la gracia de una SuperApp) un día de uso: chat + dinero + compra + viaje suman puntos y variedad</summary>

![Integración entre servicios (la gracia de una SuperApp) un día de uso: chat + dinero + compra + viaje suman puntos y variedad](capturas/tests/casos/test_servicios_test__21.png)

</details>

### `test/vms_test.dart`

✅ 22 casos en verde.

<details><summary>✅ 1. InicioViewModel muestra saldo, puntos, nivel y no leídos</summary>

![InicioViewModel muestra saldo, puntos, nivel y no leídos](capturas/tests/casos/test_vms_test__01.png)

</details>

<details><summary>✅ 2. InicioViewModel la sugerencia cambia cuando el usuario ya usó el servicio</summary>

![InicioViewModel la sugerencia cambia cuando el usuario ya usó el servicio](capturas/tests/casos/test_vms_test__02.png)

</details>

<details><summary>✅ 3. InicioViewModel cambiar de usuario avisa a la pantalla</summary>

![InicioViewModel cambiar de usuario avisa a la pantalla](capturas/tests/casos/test_vms_test__03.png)

</details>

<details><summary>✅ 4. InicioViewModel canjearTodo convierte los puntos canjeables en saldo</summary>

![InicioViewModel canjearTodo convierte los puntos canjeables en saldo](capturas/tests/casos/test_vms_test__04.png)

</details>

<details><summary>✅ 5. InicioViewModel el kill switch quita la mini-app de la lista</summary>

![InicioViewModel el kill switch quita la mini-app de la lista](capturas/tests/casos/test_vms_test__05.png)

</details>

<details><summary>✅ 6. MonederoViewModel enviar dinero funciona y avisa para refrescar el inicio</summary>

![MonederoViewModel enviar dinero funciona y avisa para refrescar el inicio](capturas/tests/casos/test_vms_test__06.png)

</details>

<details><summary>✅ 7. MonederoViewModel un error del negocio se muestra con su mensaje claro</summary>

![MonederoViewModel un error del negocio se muestra con su mensaje claro](capturas/tests/casos/test_vms_test__07.png)

</details>

<details><summary>✅ 8. MonederoViewModel un error inesperado no revela detalles</summary>

![MonederoViewModel un error inesperado no revela detalles](capturas/tests/casos/test_vms_test__08.png)

</details>

<details><summary>✅ 9. ChatViewModel abrir marca como leídos y enviar agrega el mensaje</summary>

![ChatViewModel abrir marca como leídos y enviar agrega el mensaje](capturas/tests/casos/test_vms_test__09.png)

</details>

<details><summary>✅ 10. ChatViewModel mensaje vacío muestra aviso y no se envía</summary>

![ChatViewModel mensaje vacío muestra aviso y no se envía](capturas/tests/casos/test_vms_test__10.png)

</details>

<details><summary>✅ 11. ChatViewModel enviar dinero desde el chat</summary>

![ChatViewModel enviar dinero desde el chat](capturas/tests/casos/test_vms_test__11.png)

</details>

<details><summary>✅ 12. TiendaViewModel arma el carrito, calcula el total y compra</summary>

![TiendaViewModel arma el carrito, calcula el total y compra](capturas/tests/casos/test_vms_test__12.png)

</details>

<details><summary>✅ 13. TiendaViewModel quitar cantidades elimina la línea</summary>

![TiendaViewModel quitar cantidades elimina la línea](capturas/tests/casos/test_vms_test__13.png)

</details>

<details><summary>✅ 14. TiendaViewModel sin saldo: error claro y el carrito se conserva</summary>

![TiendaViewModel sin saldo: error claro y el carrito se conserva](capturas/tests/casos/test_vms_test__14.png)

</details>

<details><summary>✅ 15. TiendaViewModel volver limpia la selección</summary>

![TiendaViewModel volver limpia la selección](capturas/tests/casos/test_vms_test__15.png)

</details>

<details><summary>✅ 16. ViajesViewModel recorrido completo: pedir, aceptar, iniciar, llegar y pagar</summary>

![ViajesViewModel recorrido completo: pedir, aceptar, iniciar, llegar y pagar](capturas/tests/casos/test_vms_test__16.png)

</details>

<details><summary>✅ 17. ViajesViewModel origen igual a destino no se puede pedir</summary>

![ViajesViewModel origen igual a destino no se puede pedir](capturas/tests/casos/test_vms_test__17.png)

</details>

<details><summary>✅ 18. ViajesViewModel una acción fuera de orden muestra un mensaje claro</summary>

![ViajesViewModel una acción fuera de orden muestra un mensaje claro](capturas/tests/casos/test_vms_test__18.png)

</details>

<details><summary>✅ 19. ViajesViewModel con el kill switch apagado, pedir un viaje falla con un aviso amable</summary>

![ViajesViewModel con el kill switch apagado, pedir un viaje falla con un aviso amable](capturas/tests/casos/test_vms_test__19.png)

</details>

<details><summary>✅ 20. MetricasViewModel (datos sintéticos con semilla) es reproducible: misma semilla, mismos números</summary>

![MetricasViewModel (datos sintéticos con semilla) es reproducible: misma semilla, mismos números](capturas/tests/casos/test_vms_test__20.png)

</details>

<details><summary>✅ 21. MetricasViewModel (datos sintéticos con semilla) coherencia: DAU ≤ WAU ≤ MAU y las tasas están entre 0 y 1</summary>

![MetricasViewModel (datos sintéticos con semilla) coherencia: DAU ≤ WAU ≤ MAU y las tasas están entre 0 y 1](capturas/tests/casos/test_vms_test__21.png)

</details>

<details><summary>✅ 22. MetricasViewModel (datos sintéticos con semilla) la retención baja con los días: D1 ≥ D7 (los usuarios se van yendo)</summary>

![MetricasViewModel (datos sintéticos con semilla) la retención baja con los días: D1 ≥ D7 (los usuarios se van yendo)](capturas/tests/casos/test_vms_test__22.png)

</details>

<!-- capturas-tests:fin -->
