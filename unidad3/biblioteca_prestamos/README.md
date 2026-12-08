# Biblioteca con Préstamos

Proyecto Flutter (Dart puro): biblioteca con **préstamos de libros**, plazo de **14 días**, vencimiento, **retraso**, **multa por día**, disponibilidad, `prestadosA`, `retrasados`, `historial`, re-prestar, validación. No es Lotería; tema libre.



## Pruebas (18)

### `test/biblioteca_prestamos_test.dart`

1. registrar un libro y listarlo
![alt text](image.png)
2. id, título y autor obligatorios (no vacíos)
![alt text](image-1.png)
3. no se puede registrar dos veces el mismo id
![alt text](image-2.png)
4. libro inexistente lanza NO_EXISTE
![alt text](image-3.png)
5. un libro disponible se puede prestar; deja de estar disponible
![alt text](image-4.png)
6. no se puede prestar dos veces el mismo libro
![alt text](image-5.png)
7. usuario obligatorio (no vacío)
![alt text](image-6.png)
8. plazo por defecto: 14 días; vencimiento = prestamo + 14
![alt text](image-7.png)
9. devolver antes del vencimiento: sin retraso ni multa
![alt text](image-8.png)
10. devolver exactamente en el vencimiento: sin retraso
![alt text](image-9.png)
> Las capturas por prueba quedan para que las tomes tú; no se incluyen imágenes.
