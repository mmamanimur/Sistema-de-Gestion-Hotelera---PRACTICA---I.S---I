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
| CP-011-01 | HU-011 | Noche dentro de temporada | Unidad | Aplicar tarifa especial |
| CP-011-02 | HU-011 | Noche fuera de temporada | Unidad | Aplicar tarifa base |
| CP-011-03 | HU-011 | Rango solapado para habitación | Integración | Rechazar creación o actualización |
| CP-011-04 | HU-011 | Reserva con noches dentro y fuera de temporada | Unidad | Sumar el precio correcto por noche y guardar el total |
| CP-013-01 | HU-013 | Reserva válida | Integración | Código único y persistencia |
| CP-013-02 | HU-013 | Fechas no disponibles | Integración | Operación rechazada |
| CP-013-03 | HU-013 | Huésped inexistente | Integración | Error de validación |
| CP-016-01 | HU-016 | Cancelación exactamente 48 horas antes | Unidad | Penalidad cero |
| CP-016-02 | HU-016 | Cancelación con menos de 48 horas | Unidad | Cargo del 50% de la primera noche |
| CP-016-03 | HU-016 | Reserva en estado no cancelable | Integración | Operación denegada |
| CP-016-04 | HU-016 | Cancelación confirmada | Integración | Habitación disponible para nuevas búsquedas |

## Criterios de salida

- Todas las pruebas ejecutables aprobadas.
- Cero defectos críticos o altos abiertos.
- Criterios de aceptación documentados y trazados.
- El horario de check-in utilizado para el umbral de cancelación está confirmado.
