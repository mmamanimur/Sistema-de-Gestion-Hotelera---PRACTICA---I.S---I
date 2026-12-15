# Plan del Sprint 01

**Estado:** Completado

**Duración de referencia:** 2 semanas (propuesta; fechas del equipo no registradas)

## Objetivo

Entregar el flujo mínimo de registro y consulta de reservas.

## Historias seleccionadas

- HU-013 - Registrar reserva.

## Tareas

- [x] Validar que la salida sea posterior a la entrada.
- [x] Asociar la reserva al huésped y a la habitación.
- [x] Rechazar fechas solapadas para la misma habitación.
- [x] Generar un identificador de seguimiento.
- [x] Mantener estados de reserva y permitir reservas contiguas.
- [x] Añadir pruebas de integración para creación y validaciones.

## Incremento entregado

El API permite registrar y consultar reservas, rechaza huéspedes inexistentes, fechas inválidas y solapamientos, y permite reutilizar la habitación cuando la reserva previa está cancelada.

## Evidencia

- Pruebas API: `mvp_SGH/apps/api/app/modules/reservas/tests/test_reservas_api.py`
- Validación de sprint: ejecutar `python -m pytest -q app/modules/reservas/tests/test_reservas_api.py` desde `mvp_SGH/apps/api`.

## Definition of Done

- Criterios CA1 y CA2 verificados.
- Pruebas de éxito y rechazo aprobadas.
- Revisión de código completada.
- Issue vinculado mediante el Pull Request.
