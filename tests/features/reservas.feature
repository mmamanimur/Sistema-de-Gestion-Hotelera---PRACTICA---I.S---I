Feature: Gestión de reservas
  Como recepcionista
  Quiero gestionar reservas
  Para asegurar y liberar habitaciones

  Scenario: Aplicar una tarifa especial dentro de su rango
    Given una habitación tiene una tarifa especial vigente para la fecha 2030-12-01
    When se cotiza esa noche
    Then el sistema aplica la tarifa especial

  Scenario: Rechazar tarifas especiales solapadas
    Given una habitación ya tiene una tarifa especial del 2030-12-01 al 2030-12-05
    When el administrador registra otra tarifa para esa habitación del 2030-12-04 al 2030-12-08
    Then el sistema rechaza la nueva tarifa por solapamiento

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

  Scenario: Cancelar una reserva al menos 48 horas antes del check-in
    Given existe una reserva pendiente o confirmada que aún no tiene check-in
    And faltan al menos 48 horas para el check-in programado
    When el recepcionista cancela la reserva
    Then la reserva cambia a estado cancelada
    And la habitación queda disponible
    And la penalidad es cero

  Scenario: Cancelar una reserva con menos de 48 horas de anticipación
    Given existe una reserva pendiente o confirmada que aún no tiene check-in
    And faltan menos de 48 horas para el check-in programado
    When el recepcionista cancela la reserva
    Then la reserva cambia a estado cancelada
    And se registra un cargo del 50 por ciento de la primera noche
    And la habitación queda disponible

  Scenario: Cancelar una reserva finalizada
    Given existe una reserva finalizada
    When el recepcionista intenta cancelar la reserva
    Then el sistema rechaza la operación
