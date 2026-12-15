# Matriz de trazabilidad

| Requisito | Historia | Issue | Criterios de aceptación | Pruebas | Estado |
|---|---|---|---|---|---|
| RF-010 | HU-011 | #18 | CA1-CA4 | CP-011-01 a CP-011-04 | Reglas definidas; implementación y pruebas pendientes |
| RF-012 | HU-013 | #20 | CA1-CA2 | CP-013-01 a CP-013-03 | Implementación existente parcialmente cubierta |
| RF-014 | HU-016 | #23 | CA1-CA3 | CP-016-01 a CP-016-04 | Política definida; implementación y pruebas pendientes |

## Evidencia

- Las pruebas de reservas existentes se encuentran en `mvp_SGH/apps/api/app/modules/reservas/tests/test_reservas_api.py`.
- Las pruebas Gherkin propuestas se encuentran en `tests/features/reservas.feature`.
- Las reglas iniciales de temporada y cancelación están documentadas en `docs/requirements/business-rules.md`.
