# Planificador de Hábitos

Proyecto Flutter (Dart puro): registro diario de hábitos. `agregar`, `quitar`, `completar`, `desmarcar`, `completado`, `completados`, **racha**, `completadosEnSemana` (lunes–domingo), `tasaCompletado`, validación, persistencia en memoria. No es Lotería; tema libre.

## Cómo ejecutar

```bash
flutter test
flutter test --reporter expanded   # ver cada caso
```

Ciclo TDD seguido en cada funcionalidad: **rojo** (prueba que falla) → **verde** (código mínimo que pasa) → **refactor**.

## Pruebas (17)

### `test/planificador_habitos_test.dart`

1. se puede agregar un hábito con nombre
2. agregar hábito con id vacío lanza
3. agregar hábito con nombre vacío o en blanco lanza
4. no se puede agregar dos veces el mismo id
5. hábito inexistente lanza ErrorHabito(NO_EXISTE)
6. marcar un día como completado y consultarlo
7. la hora del día no importa; se guarda por fecha
8. marcar dos veces el mismo día no duplica
9. desmarcar quita el día
10. racha cuenta días consecutivos hasta la fecha
11. racha se rompe por un día sin completar
12. racha es 0 si la fecha no está completada
13. cruza el cambio de mes y año
14. completadosEnSemana cuenta lunes a domingo
15. tasaCompletado = días completados / días del periodo
16. tasaCompletado rechaza periodos inválidos
17. quitar un hábito borra sus marcas

> Las capturas por prueba quedan para que las tomes tú; no se incluyen imágenes.
