# Biblioteca con Préstamos

Proyecto Flutter (Dart puro): biblioteca con **préstamos de libros**, plazo de **14 días**, vencimiento, **retraso**, **multa por día**, disponibilidad, `prestadosA`, `retrasados`, `historial`, re-prestar, validación. No es Lotería; tema libre.

## Cómo ejecutar

```bash
flutter test
flutter test --reporter expanded   # ver cada caso
```

Ciclo TDD seguido en cada funcionalidad: **rojo** (prueba que falla) → **verde** (código mínimo que pasa) → **refactor**.

## Pruebas (18)

### `test/biblioteca_prestamos_test.dart`

1. registrar un libro y listarlo
2. id, título y autor obligatorios (no vacíos)
3. no se puede registrar dos veces el mismo id
4. libro inexistente lanza NO_EXISTE
5. un libro disponible se puede prestar; deja de estar disponible
6. no se puede prestar dos veces el mismo libro
7. usuario obligatorio (no vacío)
8. plazo por defecto: 14 días; vencimiento = prestamo + 14
9. devolver antes del vencimiento: sin retraso ni multa
10. devolver exactamente en el vencimiento: sin retraso
11. retraso: multa por día de retraso
12. no se puede devolver un libro no prestado
13. no se puede devolver antes de prestarlo (fecha inválida)
14. prestadosA lista préstamos activos del usuario
15. retrasados lista préstamos activos vencidos a la fecha
16. un préstamo devuelto ya no aparece en retrasados
17. historial conserva préstamos cerrados con fecha de devolución
18. tras devolver, el libro se puede volver a prestar

> Las capturas por prueba quedan para que las tomes tú; no se incluyen imágenes.
