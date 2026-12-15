# Actores del sistema

Los roles internos se basan en los roles del MVP (`admin`, `recepcion`, `cajero` y `limpieza`). El huésped usa el sitio público y no necesita una cuenta de personal.

## Administrador

Gestiona la configuración operativa del hotel, usuarios y permisos, tipos de habitación, habitaciones e inventario. La definición de tarifas especiales se relaciona con HU-011 y requiere confirmar las reglas de negocio.

## Recepcionista

Gestiona la operación de reservas y habitaciones: revisa solicitudes, confirma o cancela reservas, consulta disponibilidad y registra check-in.

## Cajero

Consulta estadías y saldos, administra cargos y pagos y completa operaciones de caja relacionadas con la estadía.

## Personal de limpieza

Gestiona tareas operativas de habitaciones y apoya la preparación del inventario.

## Huésped

Usuario externo que consulta disponibilidad, envía una solicitud de reserva y consulta su estado desde el canal público.

## Sistema

Aplica reglas automáticas de fechas, capacidad y disponibilidad; impide solapamientos, mantiene los estados de reserva y comunica la información entre el sitio público, la consola del personal y la API.
