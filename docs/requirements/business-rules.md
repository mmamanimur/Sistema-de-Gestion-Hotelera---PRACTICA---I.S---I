# Reglas de negocio iniciales

Valores recomendados para documentar y probar HU-011 y HU-016. La hora de check-in debe confirmarse con el hotel antes de usar el umbral de 48 horas en producción.

## RN-010 - Tarifas por temporada

1. Una tarifa especial aplica a una habitación específica y tiene un precio por noche mayor que cero.
2. El rango usa el formato `[fecha_inicio, fecha_fin)`: incluye la fecha inicial y excluye la final.
3. La fecha inicial debe ser anterior a la fecha final.
4. No pueden coexistir dos tarifas especiales para la misma habitación en noches solapadas. Al crear o actualizar una tarifa que se solapa, el sistema rechaza la operación.
5. El precio de cada noche de una reserva se calcula individualmente: se usa la tarifa especial si esa noche cae en su rango; de lo contrario, se usa la tarifa base.
6. El total cotizado se guarda en la reserva y no cambia retroactivamente si después se modifica una tarifa.

## RN-014 - Cancelación

1. Solo se puede cancelar una reserva en estado `pendiente` o `confirmada`, antes del check-in.
2. Con 48 horas o más antes del check-in programado, la penalidad es cero.
3. Con menos de 48 horas antes del check-in, la penalidad es el 50% del precio de la primera noche, redondeado a dos decimales en la moneda de la reserva.
4. Una reserva con check-in iniciado, finalizada, cancelada o marcada como `no_show` no se puede cancelar.
5. La penalidad calculada se registra como cargo para su regularización por el personal; no se realiza un cobro ni reembolso automático.
6. Al confirmar la cancelación, la reserva deja de bloquear la habitación para nuevas búsquedas.
7. El cálculo usa la zona horaria del hotel (`America/Lima`). Como las reservas almacenan fecha de entrada sin hora, el plazo exacto de 48 horas requiere acordar y configurar la hora de check-in. Se recomienda inicialmente las 15:00; confirmar con el hotel antes de implementar el cálculo definitivo.

## Pendientes de validación operativa

- Confirmar que las tarifas especiales se asignarán por habitación individual y no por tipo de habitación.
- Confirmar la hora de check-in usada para calcular el plazo de cancelación.
- Confirmar el procedimiento contable para aplicar la penalidad a pagos o reembolsos ya realizados.
