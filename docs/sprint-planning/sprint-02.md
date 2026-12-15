# Plan del Sprint 02

**Estado:** Planificado

**Duración de referencia:** 2 semanas (propuesta; fechas y responsables por asignar)

**Capacidad estimada:** 10 Story Points

## Objetivo

Completar reglas tarifarias por temporada y cancelación de reservas con cálculo de penalidad.

## Historias seleccionadas

- HU-011 - Actualizar tarifas por temporada.
- HU-016 - Cancelar reserva.

## Reglas acordadas para el sprint

- Rechazar tarifas especiales que se solapen para una misma habitación.
- Aplicar tarifas por noche con rango de inicio incluido y fin excluido.
- Conservar el total acordado en una reserva ya creada.
- Cancelar sin penalidad con 48 horas o más de anticipación.
- Con menos de 48 horas, registrar como cargo el 50% de la primera noche.
- No cancelar reservas con check-in iniciado, finalizadas, canceladas o `no_show`.
- Confirmar la hora de check-in (se recomienda 15:00, hora local `America/Lima`) para calcular el umbral exacto.

## Tareas

- [ ] HU-011: crear entidad y persistencia de tarifas de temporada.
- [ ] HU-011: validar rango y rechazar solapamientos por habitación.
- [ ] HU-011: calcular la cotización noche por noche y conservar el total en la reserva.
- [ ] HU-016: validar estados de reserva cancelables y plazo de cancelación.
- [ ] HU-016: calcular la penalidad y registrar el cargo en la cuenta.
- [ ] HU-016: liberar la habitación al confirmar la cancelación.
- [ ] Añadir pruebas unitarias, de integración y escenarios Gherkin para ambas historias.
- [ ] Actualizar la matriz de trazabilidad y revisar el Pull Request.

## Definition of Done

- Criterios de aceptación de HU-011 y HU-016 cubiertos.
- Pruebas automatizadas relevantes aprobadas.
- Workflow de CI aprobado.
- La hora límite de check-in y la política contable están confirmadas.
- Documentación y matriz de trazabilidad actualizadas.
