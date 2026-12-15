# Requerimientos de usuario

## Propósito

Este documento describe las necesidades de las personas que usan SUMAQ. Se elaboró a partir del README, del MVP en `mvp_SGH/` y de las historias registradas en los issues #18, #20 y #23. Las necesidades inferidas deben validarse con el Product Owner antes de considerarlas aprobadas.

## Usuarios y necesidades

### RU-001 - Consultar habitaciones disponibles

Como huésped, quiero consultar habitaciones disponibles según mis fechas y cantidad de personas, para elegir una opción adecuada antes de solicitar una reserva.

**Prioridad:** Alta  
**Base:** Sitio público de huéspedes y consulta pública de disponibilidad.

### RU-002 - Solicitar y consultar una reserva

Como huésped, quiero enviar una solicitud de reserva con mis datos y fechas de estadía, y poder consultar su estado, para organizar mi visita y saber si el hotel la confirmó.

**Prioridad:** Alta  
**Base:** Flujo público de solicitud de reserva; la confirmación se realiza desde la consola del personal.

### RU-003 - Administrar habitaciones y tarifas

Como administrador, quiero gestionar tipos de habitación, capacidad, tarifa por noche, habitaciones y su estado, para mantener actualizado el inventario del hotel.

**Prioridad:** Alta  
**Base:** Gestión de habitaciones y tipos disponible para el personal. La actualización de tarifas por temporada corresponde además a HU-011 y requiere definición de reglas.

### RU-004 - Gestionar solicitudes y reservas

Como recepcionista, quiero revisar, confirmar o cancelar reservas y registrar el ingreso del huésped, para coordinar la ocupación de habitaciones.

**Prioridad:** Alta  
**Base:** Flujo de reservas del personal y HU-013/HU-016. Las penalidades de cancelación no están definidas en la implementación consultada.

### RU-005 - Atender estadías y pagos

Como cajero, quiero consultar estadías activas, cargos y saldos, registrar pagos y consumos, y completar la salida del huésped, para mantener actualizada la cuenta de cada estadía.

**Prioridad:** Media  
**Base:** Operaciones de estadía y cuentas/pagos presentes en el MVP.

### RU-006 - Organizar tareas de limpieza

Como personal de limpieza, quiero consultar y actualizar tareas operativas de habitaciones, para coordinar su preparación y estado.

**Prioridad:** Media  
**Base:** Módulo de operación de habitaciones/tareas de limpieza presente en el MVP.

### RU-007 - Administrar accesos del personal

Como administrador, quiero crear y consultar usuarios con roles, para controlar qué operaciones puede realizar cada integrante del personal.

**Prioridad:** Media  
**Base:** Autenticación y roles de administrador, recepción, caja y limpieza.

### RU-008 - Revisar la operación del hotel

Como administrador o personal autorizado, quiero consultar la información operativa del hotel, para supervisar reservas, habitaciones y estadías.

**Prioridad:** Por validar  
**Base:** El README menciona reportes, pero el alcance exacto de reportes del MVP debe confirmarse.

## Trazabilidad inicial

| Requerimiento | Historias/issues relacionados |
|---|---|
| RU-001 | HU-013 / #20; dependencia de disponibilidad |
| RU-002 | HU-013 / #20 |
| RU-003 | HU-011 / #18 |
| RU-004 | HU-013 / #20, HU-016 / #23 |
| RU-005 | Flujos del MVP; historias por identificar |
| RU-006 | Flujos del MVP; historias por identificar |
| RU-007 | Flujos del MVP; historias por identificar |
| RU-008 | Por definir |

## Pendientes de validación

- Confirmar si HU-013 describe una reserva creada por el personal, una solicitud pública o ambos flujos.
- Definir reglas de tarifas de temporada y prioridad en caso de solapamiento.
- Definir política y penalidades de cancelación.
- Confirmar el alcance de reportes y de las tareas de limpieza.
- Acordar cuáles de estas necesidades forman parte de la entrega académica actual.
