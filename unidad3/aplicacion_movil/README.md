# aplicacion_movil

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

### `test/dominio_test.dart`

✅ 24 casos en verde.

✅ 1. dinero formatea pesos

![dinero formatea pesos](capturas/tests/casos/test_dominio_test__01.png)

✅ 2. dinero IVA incluido de 116.00 es 16.00

![dinero IVA incluido de 116.00 es 16.00](capturas/tests/casos/test_dominio_test__02.png)

✅ 3. dinero porcentaje redondea al centavo

![dinero porcentaje redondea al centavo](capturas/tests/casos/test_dominio_test__03.png)

✅ 4. producto https cuenta como modelo 3D

![producto https cuenta como modelo 3D](capturas/tests/casos/test_dominio_test__04.png)

✅ 5. producto http NO cuenta

![producto http NO cuenta](capturas/tests/casos/test_dominio_test__05.png)

✅ 6. producto sin modelo

![producto sin modelo](capturas/tests/casos/test_dominio_test__06.png)

✅ 7. carrito suma subtotal

![carrito suma subtotal](capturas/tests/casos/test_dominio_test__07.png)

✅ 8. carrito rechaza más que las existencias y queda intacto

![carrito rechaza más que las existencias y queda intacto](capturas/tests/casos/test_dominio_test__08.png)

✅ 9. carrito límite de 10 por producto

![carrito límite de 10 por producto](capturas/tests/casos/test_dominio_test__09.png)

✅ 10. carrito envío gratis desde $800

![carrito envío gratis desde $800](capturas/tests/casos/test_dominio_test__10.png)

✅ 11. carrito cupón DOLORES10 descuenta 10%

![carrito cupón DOLORES10 descuenta 10%](capturas/tests/casos/test_dominio_test__11.png)

✅ 12. carrito cupón inválido lanza

![carrito cupón inválido lanza](capturas/tests/casos/test_dominio_test__12.png)

✅ 13. carrito restaurar recorta a existencias y descarta desconocidos

![carrito restaurar recorta a existencias y descarta desconocidos](capturas/tests/casos/test_dominio_test__13.png)

✅ 14. carrito aMapas solo guarda id y cantidad

![carrito aMapas solo guarda id y cantidad](capturas/tests/casos/test_dominio_test__14.png)

✅ 15. validadores correo

![validadores correo](capturas/tests/casos/test_dominio_test__15.png)

✅ 16. validadores password

![validadores password](capturas/tests/casos/test_dominio_test__16.png)

✅ 17. validadores código postal y teléfono

![validadores código postal y teléfono](capturas/tests/casos/test_dominio_test__17.png)

✅ 18. tarjeta Luhn válidas

![tarjeta Luhn válidas](capturas/tests/casos/test_dominio_test__18.png)

✅ 19. tarjeta Luhn inválida

![tarjeta Luhn inválida](capturas/tests/casos/test_dominio_test__19.png)

✅ 20. tarjeta acepta espacios

![tarjeta acepta espacios](capturas/tests/casos/test_dominio_test__20.png)

✅ 21. tarjeta marcas

![tarjeta marcas](capturas/tests/casos/test_dominio_test__21.png)

✅ 22. tarjeta vigencia hasta el último día del mes

![tarjeta vigencia hasta el último día del mes](capturas/tests/casos/test_dominio_test__22.png)

✅ 23. tarjeta CVV de 4 dígitos solo en Amex

![tarjeta CVV de 4 dígitos solo en Amex](capturas/tests/casos/test_dominio_test__23.png)

✅ 24. tarjeta toString nunca muestra el número completo

![tarjeta toString nunca muestra el número completo](capturas/tests/casos/test_dominio_test__24.png)

### `test/servicios_test.dart`

✅ 22 casos en verde.

✅ 1. pasarela simulada aprueba tarjeta de prueba

![pasarela simulada aprueba tarjeta de prueba](capturas/tests/casos/test_servicios_test__01.png)

✅ 2. pasarela simulada rechaza tarjeta 0002

![pasarela simulada rechaza tarjeta 0002](capturas/tests/casos/test_servicios_test__02.png)

✅ 3. pasarela simulada IDEMPOTENCIA: misma clave dos veces cobra una sola vez

![pasarela simulada IDEMPOTENCIA: misma clave dos veces cobra una sola vez](capturas/tests/casos/test_servicios_test__03.png)

✅ 4. pasarela simulada claves distintas sí cobran por separado

![pasarela simulada claves distintas sí cobran por separado](capturas/tests/casos/test_servicios_test__04.png)

✅ 5. checkout compra exitosa guarda orden y descuenta inventario

![checkout compra exitosa guarda orden y descuenta inventario](capturas/tests/casos/test_servicios_test__05.png)

✅ 6. checkout rechazo: sin orden y sin tocar inventario

![checkout rechazo: sin orden y sin tocar inventario](capturas/tests/casos/test_servicios_test__06.png)

✅ 7. checkout precio cambió: se rechaza ANTES de cobrar

![checkout precio cambió: se rechaza ANTES de cobrar](capturas/tests/casos/test_servicios_test__07.png)

✅ 8. checkout tarjeta con Luhn inválido no llega a la pasarela

![checkout tarjeta con Luhn inválido no llega a la pasarela](capturas/tests/casos/test_servicios_test__08.png)

✅ 9. checkout carrito vacío

![checkout carrito vacío](capturas/tests/casos/test_servicios_test__09.png)

✅ 10. checkout dirección inválida

![checkout dirección inválida](capturas/tests/casos/test_servicios_test__10.png)

✅ 11. bloqueo de intentos bloquea al 5.º fallo y se libera con el tiempo

![bloqueo de intentos bloquea al 5.º fallo y se libera con el tiempo](capturas/tests/casos/test_servicios_test__11.png)

✅ 12. bloqueo de intentos un éxito reinicia el conteo

![bloqueo de intentos un éxito reinicia el conteo](capturas/tests/casos/test_servicios_test__12.png)

✅ 13. auth simulada registra, abre sesión y guarda token

![auth simulada registra, abre sesión y guarda token](capturas/tests/casos/test_servicios_test__13.png)

✅ 14. auth simulada correo duplicado (sin importar mayúsculas)

![auth simulada correo duplicado (sin importar mayúsculas)](capturas/tests/casos/test_servicios_test__14.png)

✅ 15. auth simulada contraseña débil se rechaza

![auth simulada contraseña débil se rechaza](capturas/tests/casos/test_servicios_test__15.png)

✅ 16. auth simulada login correcto

![auth simulada login correcto](capturas/tests/casos/test_servicios_test__16.png)

✅ 17. auth simulada mismo error genérico si el correo no existe o la clave es mala

![auth simulada mismo error genérico si el correo no existe o la clave es mala](capturas/tests/casos/test_servicios_test__17.png)

✅ 18. auth simulada se bloquea tras 5 fallos, incluso con la clave correcta

![auth simulada se bloquea tras 5 fallos, incluso con la clave correcta](capturas/tests/casos/test_servicios_test__18.png)

✅ 19. auth simulada restaurar sesión y cerrar sesión

![auth simulada restaurar sesión y cerrar sesión](capturas/tests/casos/test_servicios_test__19.png)

✅ 20. auth simulada token inválido en el almacén se descarta

![auth simulada token inválido en el almacén se descarta](capturas/tests/casos/test_servicios_test__20.png)

✅ 21. auth simulada actualizar perfil sin sesión lanza

![auth simulada actualizar perfil sin sesión lanza](capturas/tests/casos/test_servicios_test__21.png)

✅ 22. auth simulada actualizar perfil guarda dirección pero no cambia el correo

![auth simulada actualizar perfil guarda dirección pero no cambia el correo](capturas/tests/casos/test_servicios_test__22.png)

### `test/viewmodels_test.dart`

✅ 14 casos en verde.

✅ 1. CatalogoViewModel filtra por categoría, texto y AR combinados

![CatalogoViewModel filtra por categoría, texto y AR combinados](capturas/tests/casos/test_viewmodels_test__01.png)

✅ 2. CatalogoViewModel la búsqueda ignora mayúsculas

![CatalogoViewModel la búsqueda ignora mayúsculas](capturas/tests/casos/test_viewmodels_test__02.png)

✅ 3. CarritoViewModel agregar persiste

![CarritoViewModel agregar persiste](capturas/tests/casos/test_viewmodels_test__03.png)

✅ 4. CarritoViewModel error deja mensaje y no persiste el cambio

![CarritoViewModel error deja mensaje y no persiste el cambio](capturas/tests/casos/test_viewmodels_test__04.png)

✅ 5. CarritoViewModel restaurar recupera el carrito guardado

![CarritoViewModel restaurar recupera el carrito guardado](capturas/tests/casos/test_viewmodels_test__05.png)

✅ 6. CarritoViewModel cupón inválido genera mensaje

![CarritoViewModel cupón inválido genera mensaje](capturas/tests/casos/test_viewmodels_test__06.png)

✅ 7. SesionViewModel registrar deja al usuario autenticado

![SesionViewModel registrar deja al usuario autenticado](capturas/tests/casos/test_viewmodels_test__07.png)

✅ 8. SesionViewModel error de login muestra mensaje genérico

![SesionViewModel error de login muestra mensaje genérico](capturas/tests/casos/test_viewmodels_test__08.png)

✅ 9. SesionViewModel favoritos se alternan

![SesionViewModel favoritos se alternan](capturas/tests/casos/test_viewmodels_test__09.png)

✅ 10. CheckoutViewModel dirección inválida no avanza de paso

![CheckoutViewModel dirección inválida no avanza de paso](capturas/tests/casos/test_viewmodels_test__10.png)

✅ 11. CheckoutViewModel pago exitoso llega a confirmación

![CheckoutViewModel pago exitoso llega a confirmación](capturas/tests/casos/test_viewmodels_test__11.png)

✅ 12. CheckoutViewModel tras un error de red se REUSA la clave de idempotencia

![CheckoutViewModel tras un error de red se REUSA la clave de idempotencia](capturas/tests/casos/test_viewmodels_test__12.png)

✅ 13. CheckoutViewModel tras un rechazo definitivo se RENUEVA la clave

![CheckoutViewModel tras un rechazo definitivo se RENUEVA la clave](capturas/tests/casos/test_viewmodels_test__13.png)

✅ 14. CheckoutViewModel doble toque: el segundo pago simultáneo se ignora

![CheckoutViewModel doble toque: el segundo pago simultáneo se ignora](capturas/tests/casos/test_viewmodels_test__14.png)

<!-- capturas-tests:fin -->
