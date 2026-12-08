# Planificador de Hábitos

Proyecto Flutter (Dart puro): registro diario de hábitos. `agregar`, `quitar`, `completar`, `desmarcar`, `completado`, `completados`, **racha**, `completadosEnSemana` (lunes–domingo), `tasaCompletado`, validación, persistencia en memoria.


## Pruebas (17)

### `test/planificador_habitos_test.dart`

1. se puede agregar un hábito con nombre
![alt text](image-13.png)

![alt text](image.png)
2. agregar hábito con id vacío lanza
![alt text](image-14.png)

![alt text](image-1.png)
3. agregar hábito con nombre vacío o en blanco lanza
![alt text](image-2.png)
4. no se puede agregar dos veces el mismo id
![alt text](image-16.png)
![alt text](image-3.png)
5. hábito inexistente lanza ErrorHabito(NO_EXISTE)
![alt text](image-15.png)

![alt text](image-4.png)
6. marcar un día como completado y consultarlo
![alt text](image-17.png)

![alt text](image-5.png)
7. la hora del día no importa; se guarda por fecha
![alt text](image-18.png)

![alt text](image-6.png)
8. marcar dos veces el mismo día no duplica
![alt text](image-19.png)

![alt text](image-7.png)
9. desmarcar quita el día
![alt text](image-8.png)
10. racha cuenta días consecutivos hasta la fecha
![alt text](image-9.png)
11. racha se rompe por un día sin completar
![alt text](image-10.png)
12. racha es 0 si la fecha no está completada
![alt text](image-11.png)
13. cruza el cambio de mes y año
![alt text](image-12.png)


> Las capturas por prueba quedan para que las tomes tú; no se incluyen imágenes.
