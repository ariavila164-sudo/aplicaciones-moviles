# aplicacion_movil

A new Flutter project.

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

Cada imagen recorta la salida real de **ese caso** de la ejecución completa del archivo:
`flutter test <archivo> --reporter expanded` (o `node --test` para el proxy).
Se muestran todos los casos, uno por uno, incluidos los fallos.

### `test/dominio_test.dart`

✅ 24 casos en verde.

<details><summary>✅ 1. dinero formatea pesos</summary>

![dinero formatea pesos](capturas/tests/casos/test_dominio_test__01.png)

</details>

<details><summary>✅ 2. dinero IVA incluido de 116.00 es 16.00</summary>

![dinero IVA incluido de 116.00 es 16.00](capturas/tests/casos/test_dominio_test__02.png)

</details>

<details><summary>✅ 3. dinero porcentaje redondea al centavo</summary>

![dinero porcentaje redondea al centavo](capturas/tests/casos/test_dominio_test__03.png)

</details>

<details><summary>✅ 4. producto https cuenta como modelo 3D</summary>

![producto https cuenta como modelo 3D](capturas/tests/casos/test_dominio_test__04.png)

</details>

<details><summary>✅ 5. producto http NO cuenta</summary>

![producto http NO cuenta](capturas/tests/casos/test_dominio_test__05.png)

</details>

<details><summary>✅ 6. producto sin modelo</summary>

![producto sin modelo](capturas/tests/casos/test_dominio_test__06.png)

</details>

<details><summary>✅ 7. carrito suma subtotal</summary>

![carrito suma subtotal](capturas/tests/casos/test_dominio_test__07.png)

</details>

<details><summary>✅ 8. carrito rechaza más que las existencias y queda intacto</summary>

![carrito rechaza más que las existencias y queda intacto](capturas/tests/casos/test_dominio_test__08.png)

</details>

<details><summary>✅ 9. carrito límite de 10 por producto</summary>

![carrito límite de 10 por producto](capturas/tests/casos/test_dominio_test__09.png)

</details>

<details><summary>✅ 10. carrito envío gratis desde $800</summary>

![carrito envío gratis desde $800](capturas/tests/casos/test_dominio_test__10.png)

</details>

<details><summary>✅ 11. carrito cupón DOLORES10 descuenta 10%</summary>

![carrito cupón DOLORES10 descuenta 10%](capturas/tests/casos/test_dominio_test__11.png)

</details>

<details><summary>✅ 12. carrito cupón inválido lanza</summary>

![carrito cupón inválido lanza](capturas/tests/casos/test_dominio_test__12.png)

</details>

<details><summary>✅ 13. carrito restaurar recorta a existencias y descarta desconocidos</summary>

![carrito restaurar recorta a existencias y descarta desconocidos](capturas/tests/casos/test_dominio_test__13.png)

</details>

<details><summary>✅ 14. carrito aMapas solo guarda id y cantidad</summary>

![carrito aMapas solo guarda id y cantidad](capturas/tests/casos/test_dominio_test__14.png)

</details>

<details><summary>✅ 15. validadores correo</summary>

![validadores correo](capturas/tests/casos/test_dominio_test__15.png)

</details>

<details><summary>✅ 16. validadores password</summary>

![validadores password](capturas/tests/casos/test_dominio_test__16.png)

</details>

<details><summary>✅ 17. validadores código postal y teléfono</summary>

![validadores código postal y teléfono](capturas/tests/casos/test_dominio_test__17.png)

</details>

<details><summary>✅ 18. tarjeta Luhn válidas</summary>

![tarjeta Luhn válidas](capturas/tests/casos/test_dominio_test__18.png)

</details>

<details><summary>✅ 19. tarjeta Luhn inválida</summary>

![tarjeta Luhn inválida](capturas/tests/casos/test_dominio_test__19.png)

</details>

<details><summary>✅ 20. tarjeta acepta espacios</summary>

![tarjeta acepta espacios](capturas/tests/casos/test_dominio_test__20.png)

</details>

<details><summary>✅ 21. tarjeta marcas</summary>

![tarjeta marcas](capturas/tests/casos/test_dominio_test__21.png)

</details>

<details><summary>✅ 22. tarjeta vigencia hasta el último día del mes</summary>

![tarjeta vigencia hasta el último día del mes](capturas/tests/casos/test_dominio_test__22.png)

</details>

<details><summary>✅ 23. tarjeta CVV de 4 dígitos solo en Amex</summary>

![tarjeta CVV de 4 dígitos solo en Amex](capturas/tests/casos/test_dominio_test__23.png)

</details>

<details><summary>✅ 24. tarjeta toString nunca muestra el número completo</summary>

![tarjeta toString nunca muestra el número completo](capturas/tests/casos/test_dominio_test__24.png)

</details>

### `test/servicios_test.dart`

✅ 22 casos en verde.

<details><summary>✅ 1. pasarela simulada aprueba tarjeta de prueba</summary>

![pasarela simulada aprueba tarjeta de prueba](capturas/tests/casos/test_servicios_test__01.png)

</details>

<details><summary>✅ 2. pasarela simulada rechaza tarjeta 0002</summary>

![pasarela simulada rechaza tarjeta 0002](capturas/tests/casos/test_servicios_test__02.png)

</details>

<details><summary>✅ 3. pasarela simulada IDEMPOTENCIA: misma clave dos veces cobra una sola vez</summary>

![pasarela simulada IDEMPOTENCIA: misma clave dos veces cobra una sola vez](capturas/tests/casos/test_servicios_test__03.png)

</details>

<details><summary>✅ 4. pasarela simulada claves distintas sí cobran por separado</summary>

![pasarela simulada claves distintas sí cobran por separado](capturas/tests/casos/test_servicios_test__04.png)

</details>

<details><summary>✅ 5. checkout compra exitosa guarda orden y descuenta inventario</summary>

![checkout compra exitosa guarda orden y descuenta inventario](capturas/tests/casos/test_servicios_test__05.png)

</details>

<details><summary>✅ 6. checkout rechazo: sin orden y sin tocar inventario</summary>

![checkout rechazo: sin orden y sin tocar inventario](capturas/tests/casos/test_servicios_test__06.png)

</details>

<details><summary>✅ 7. checkout precio cambió: se rechaza ANTES de cobrar</summary>

![checkout precio cambió: se rechaza ANTES de cobrar](capturas/tests/casos/test_servicios_test__07.png)

</details>

<details><summary>✅ 8. checkout tarjeta con Luhn inválido no llega a la pasarela</summary>

![checkout tarjeta con Luhn inválido no llega a la pasarela](capturas/tests/casos/test_servicios_test__08.png)

</details>

<details><summary>✅ 9. checkout carrito vacío</summary>

![checkout carrito vacío](capturas/tests/casos/test_servicios_test__09.png)

</details>

<details><summary>✅ 10. checkout dirección inválida</summary>

![checkout dirección inválida](capturas/tests/casos/test_servicios_test__10.png)

</details>

<details><summary>✅ 11. bloqueo de intentos bloquea al 5.º fallo y se libera con el tiempo</summary>

![bloqueo de intentos bloquea al 5.º fallo y se libera con el tiempo](capturas/tests/casos/test_servicios_test__11.png)

</details>

<details><summary>✅ 12. bloqueo de intentos un éxito reinicia el conteo</summary>

![bloqueo de intentos un éxito reinicia el conteo](capturas/tests/casos/test_servicios_test__12.png)

</details>

<details><summary>✅ 13. auth simulada registra, abre sesión y guarda token</summary>

![auth simulada registra, abre sesión y guarda token](capturas/tests/casos/test_servicios_test__13.png)

</details>

<details><summary>✅ 14. auth simulada correo duplicado (sin importar mayúsculas)</summary>

![auth simulada correo duplicado (sin importar mayúsculas)](capturas/tests/casos/test_servicios_test__14.png)

</details>

<details><summary>✅ 15. auth simulada contraseña débil se rechaza</summary>

![auth simulada contraseña débil se rechaza](capturas/tests/casos/test_servicios_test__15.png)

</details>

<details><summary>✅ 16. auth simulada login correcto</summary>

![auth simulada login correcto](capturas/tests/casos/test_servicios_test__16.png)

</details>

<details><summary>✅ 17. auth simulada mismo error genérico si el correo no existe o la clave es mala</summary>

![auth simulada mismo error genérico si el correo no existe o la clave es mala](capturas/tests/casos/test_servicios_test__17.png)

</details>

<details><summary>✅ 18. auth simulada se bloquea tras 5 fallos, incluso con la clave correcta</summary>

![auth simulada se bloquea tras 5 fallos, incluso con la clave correcta](capturas/tests/casos/test_servicios_test__18.png)

</details>

<details><summary>✅ 19. auth simulada restaurar sesión y cerrar sesión</summary>

![auth simulada restaurar sesión y cerrar sesión](capturas/tests/casos/test_servicios_test__19.png)

</details>

<details><summary>✅ 20. auth simulada token inválido en el almacén se descarta</summary>

![auth simulada token inválido en el almacén se descarta](capturas/tests/casos/test_servicios_test__20.png)

</details>

<details><summary>✅ 21. auth simulada actualizar perfil sin sesión lanza</summary>

![auth simulada actualizar perfil sin sesión lanza](capturas/tests/casos/test_servicios_test__21.png)

</details>

<details><summary>✅ 22. auth simulada actualizar perfil guarda dirección pero no cambia el correo</summary>

![auth simulada actualizar perfil guarda dirección pero no cambia el correo](capturas/tests/casos/test_servicios_test__22.png)

</details>

### `test/viewmodels_test.dart`

✅ 14 casos en verde.

<details><summary>✅ 1. CatalogoViewModel filtra por categoría, texto y AR combinados</summary>

![CatalogoViewModel filtra por categoría, texto y AR combinados](capturas/tests/casos/test_viewmodels_test__01.png)

</details>

<details><summary>✅ 2. CatalogoViewModel la búsqueda ignora mayúsculas</summary>

![CatalogoViewModel la búsqueda ignora mayúsculas](capturas/tests/casos/test_viewmodels_test__02.png)

</details>

<details><summary>✅ 3. CarritoViewModel agregar persiste</summary>

![CarritoViewModel agregar persiste](capturas/tests/casos/test_viewmodels_test__03.png)

</details>

<details><summary>✅ 4. CarritoViewModel error deja mensaje y no persiste el cambio</summary>

![CarritoViewModel error deja mensaje y no persiste el cambio](capturas/tests/casos/test_viewmodels_test__04.png)

</details>

<details><summary>✅ 5. CarritoViewModel restaurar recupera el carrito guardado</summary>

![CarritoViewModel restaurar recupera el carrito guardado](capturas/tests/casos/test_viewmodels_test__05.png)

</details>

<details><summary>✅ 6. CarritoViewModel cupón inválido genera mensaje</summary>

![CarritoViewModel cupón inválido genera mensaje](capturas/tests/casos/test_viewmodels_test__06.png)

</details>

<details><summary>✅ 7. SesionViewModel registrar deja al usuario autenticado</summary>

![SesionViewModel registrar deja al usuario autenticado](capturas/tests/casos/test_viewmodels_test__07.png)

</details>

<details><summary>✅ 8. SesionViewModel error de login muestra mensaje genérico</summary>

![SesionViewModel error de login muestra mensaje genérico](capturas/tests/casos/test_viewmodels_test__08.png)

</details>

<details><summary>✅ 9. SesionViewModel favoritos se alternan</summary>

![SesionViewModel favoritos se alternan](capturas/tests/casos/test_viewmodels_test__09.png)

</details>

<details><summary>✅ 10. CheckoutViewModel dirección inválida no avanza de paso</summary>

![CheckoutViewModel dirección inválida no avanza de paso](capturas/tests/casos/test_viewmodels_test__10.png)

</details>

<details><summary>✅ 11. CheckoutViewModel pago exitoso llega a confirmación</summary>

![CheckoutViewModel pago exitoso llega a confirmación](capturas/tests/casos/test_viewmodels_test__11.png)

</details>

<details><summary>✅ 12. CheckoutViewModel tras un error de red se REUSA la clave de idempotencia</summary>

![CheckoutViewModel tras un error de red se REUSA la clave de idempotencia](capturas/tests/casos/test_viewmodels_test__12.png)

</details>

<details><summary>✅ 13. CheckoutViewModel tras un rechazo definitivo se RENUEVA la clave</summary>

![CheckoutViewModel tras un rechazo definitivo se RENUEVA la clave](capturas/tests/casos/test_viewmodels_test__13.png)

</details>

<details><summary>✅ 14. CheckoutViewModel doble toque: el segundo pago simultáneo se ignora</summary>

![CheckoutViewModel doble toque: el segundo pago simultáneo se ignora](capturas/tests/casos/test_viewmodels_test__14.png)

</details>

<!-- capturas-tests:fin -->
