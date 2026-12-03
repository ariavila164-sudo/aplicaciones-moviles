# directorio_dolorence

A new Flutter project.


leer todos los campos fallo 
![alt text](image.png)

leer todos los campos pasa 
![alt text](image-1.png)

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

Cada imagen recorta la salida real de **ese caso** de la ejecución completa del archivo:
`flutter test <archivo> --reporter expanded` (o `node --test` para el proxy).
Se muestran todos los casos, uno por uno, incluidos los fallos.

### `test/negocio_api_test.dart`

✅ 1 caso en verde.

<details><summary>✅ 1. listar convierte el JSON en objetos Negocio</summary>

![listar convierte el JSON en objetos Negocio](capturas/tests/casos/test_negocio_api_test__01.png)

</details>

### `test/negocio_test.dart`

✅ 4 casos en verde.

<details><summary>✅ 1. desdeJson lee todos los campos</summary>

![desdeJson lee todos los campos](capturas/tests/casos/test_negocio_test__01.png)

</details>

<details><summary>✅ 2. campos opcionales ausentes usan valores por omisión</summary>

![campos opcionales ausentes usan valores por omisión](capturas/tests/casos/test_negocio_test__02.png)

</details>

<details><summary>✅ 3. aJson no manda id cuando es nuevo</summary>

![aJson no manda id cuando es nuevo](capturas/tests/casos/test_negocio_test__03.png)

</details>

<details><summary>✅ 4. copiarCon cambia solo el favorito</summary>

![copiarCon cambia solo el favorito](capturas/tests/casos/test_negocio_test__04.png)

</details>

### Evidencia de fallos corregidos

Estos casos fallaban antes del arreglo; se conserva la captura real del error.

<details><summary>❌ listar convierte el JSON en objetos Negocio</summary>

![Fallo: listar convierte el JSON en objetos Negocio](capturas/tests/fallos/negocio_api.png)

</details>

<!-- capturas-tests:fin -->
