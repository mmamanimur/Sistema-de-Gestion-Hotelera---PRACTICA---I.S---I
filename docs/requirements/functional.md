# Requisitos funcionales

Requisitos funcionales iniciales de SUMAQ. Se mantienen los identificadores RF-010, RF-012 y RF-014 de las historias ya registradas.

| ID | Requisito | Historia / referencia |
|---|---|---|
| RF-001 | El sistema debe permitir que el personal inicie sesión y limitar las operaciones según su rol. | RU-007 |
| RF-002 | El administrador debe poder gestionar tipos de habitación, habitaciones y su estado. | RU-003 |
| RF-003 | El huésped debe poder consultar habitaciones disponibles indicando fechas y cantidad de personas. | RU-001 |
| RF-004 | El huésped debe poder enviar una solicitud de reserva y consultar su estado con el código de reserva y su correo. | RU-002 |
| RF-010 | El administrador debe poder definir tarifas especiales por habitación y rango de fechas; el sistema debe calcular el precio por noche y rechazar rangos solapados para la misma habitación. | HU-011 / issue #18 |
| RF-012 | El sistema debe registrar una reserva asociada a un huésped, una habitación y fechas válidas, y asignarle un identificador de seguimiento. | HU-013 / issue #20 |
| RF-014 | El personal autorizado debe poder cancelar reservas pendientes o confirmadas antes del check-in; el sistema debe calcular la penalidad aplicable, actualizar el estado y liberar la habitación. | HU-016 / issue #23 |
| RF-005 | El personal autorizado debe poder registrar el check-in y el check-out de una estadía. | RU-005 |
| RF-006 | El cajero debe poder consultar cargos y registrar pagos asociados a una estadía. | RU-005 |
| RF-007 | El personal de limpieza debe poder consultar y actualizar tareas asignadas a habitaciones. | RU-006 |

## Reglas y pendientes

- Las solicitudes públicas se registran inicialmente como pendientes y el personal las confirma.
- Una habitación no debe aceptar reservas activas que se solapen en fechas.
- Las reglas recomendadas para rangos, precios y solapamientos están en [Reglas de negocio](business-rules.md).
- La penalidad recomendada es cero con 48 horas o más de anticipación y 50% de la primera noche con menos de 48 horas. La hora de check-in debe confirmarse para hacer preciso el cálculo.
- RF-005, RF-006 y RF-007 son requisitos iniciales basados en los módulos existentes; confirmar su alcance para la entrega.
