# Actores del sistema

## Administrador

Usuario autorizado con responsabilidad de configurar las reglas comerciales del hotel.

Responsabilidades relacionadas con las historias documentadas:

- Definir tarifas especiales por temporada o evento.
- Gestionar habitaciones e inventario.
- Configurar las políticas que corresponda.

## Recepcionista / Personal autorizado

Usuario operativo encargado de atender reservas y estancias.

Responsabilidades relacionadas con las historias documentadas:

- Registrar reservas asociadas a huésped, habitación y fechas.
- Verificar disponibilidad.
- Cancelar reservas autorizadas.
- Liberar habitaciones al confirmar una cancelación.

## Huésped

Entidad o cliente cuya reserva queda registrada en el sistema.

Responsabilidades relacionadas:

- Ser identificado mediante un registro válido.
- Estar asociado a una reserva.

## Sistema

Componente automatizado que aplica las reglas de negocio.

Responsabilidades relacionadas:

- Calcular tarifas por fecha.
- Validar disponibilidad y solapamientos.
- Generar identificadores únicos de reserva.
- Cambiar estados.
- Liberar inventario al cancelar una reserva.
