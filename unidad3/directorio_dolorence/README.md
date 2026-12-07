# directorio_dolorence

![alt text](image.png)

![alt text](image-1.png)

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

### `test/negocio_api_test.dart`

✅ 1 caso en verde.

✅ 1. listar convierte el JSON en objetos Negocio

![listar convierte el JSON en objetos Negocio](capturas/tests/casos/test_negocio_api_test__01.png)

### `test/negocio_test.dart`

✅ 4 casos en verde.

✅ 1. desdeJson lee todos los campos

![desdeJson lee todos los campos](capturas/tests/casos/test_negocio_test__01.png)

✅ 2. campos opcionales ausentes usan valores por omisión

![campos opcionales ausentes usan valores por omisión](capturas/tests/casos/test_negocio_test__02.png)

✅ 3. aJson no manda id cuando es nuevo

![aJson no manda id cuando es nuevo](capturas/tests/casos/test_negocio_test__03.png)

✅ 4. copiarCon cambia solo el favorito

![copiarCon cambia solo el favorito](capturas/tests/casos/test_negocio_test__04.png)

### Evidencia de fallos corregidos

❌ listar convierte el JSON en objetos Negocio

![Fallo: listar convierte el JSON en objetos Negocio](capturas/tests/fallos/negocio_api.png)

<!-- capturas-tests:fin -->
