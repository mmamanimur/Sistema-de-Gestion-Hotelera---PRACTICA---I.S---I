Feature: Gestión de reservas
  Como recepcionista
  Quiero gestionar reservas
  Para asegurar y liberar habitaciones

  Scenario: Registrar una reserva válida
    Given existe un huésped registrado
    And existe una habitación disponible
    When el recepcionista registra la reserva entre el 2030-12-01 y el 2030-12-05
    Then el sistema genera un código único
    And vincula el huésped y la habitación
    And crea la reserva en estado pendiente

  Scenario: Rechazar una habitación no disponible
    Given existe una reserva confirmada que ocupa una habitación en las fechas solicitadas
    When el recepcionista intenta registrar otra reserva solapada
    Then el sistema rechaza la reserva

  Scenario: Rechazar un huésped inexistente
    Given el identificador del huésped no existe
    When el recepcionista intenta registrar una reserva
    Then el sistema rechaza la operación

  Scenario: Cancelar una reserva activa dentro del plazo
    Given existe una reserva activa dentro del plazo permitido
    When el recepcionista cancela la reserva
    Then la reserva cambia a estado cancelada
    And la habitación queda disponible
    And la penalidad es cero

  Scenario: Cancelar una reserva finalizada
    Given existe una reserva finalizada
    When el recepcionista intenta cancelar la reserva
    Then el sistema rechaza la operación
