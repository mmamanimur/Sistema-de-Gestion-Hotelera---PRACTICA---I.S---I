# Plan de Pruebas

## Alcance

Las pruebas cubren HU-011, HU-013 y HU-016.

## Estrategias

- Pruebas unitarias: cálculos, estados y validaciones.
- Pruebas de integración: persistencia y endpoints.
- Pruebas Gherkin: criterios de aceptación.
- Pruebas de regresión: reservas existentes y reglas de disponibilidad.

## Casos principales

| ID | Historia | Caso | Tipo | Resultado esperado |
|---|---|---|---|---|
| CP-011-01 | HU-011 | Fecha dentro de temporada | Unidad | Aplicar tarifa especial |
| CP-011-02 | HU-011 | Fecha fuera de temporada | Unidad | Aplicar tarifa base |
| CP-011-03 | HU-011 | Tarifas solapadas | Unidad | Aplicar regla aprobada |
| CP-013-01 | HU-013 | Reserva válida | Integración | Código único y persistencia |
| CP-013-02 | HU-013 | Fechas no disponibles | Integración | Operación rechazada |
| CP-013-03 | HU-013 | Huésped inexistente | Integración | Error de validación |
| CP-016-01 | HU-016 | Cancelación dentro del plazo | Unidad | Penalidad cero |
| CP-016-02 | HU-016 | Cancelación fuera del plazo | Unidad | Penalidad calculada |
| CP-016-03 | HU-016 | Reserva finalizada | Integración | Operación denegada |

## Criterios de salida

- Todas las pruebas ejecutables aprobadas.
- Cero defectos críticos o altos abiertos.
- Criterios de aceptación documentados y trazados.
