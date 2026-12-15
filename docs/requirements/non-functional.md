# Requisitos no funcionales

Requisitos de calidad iniciales y simples. Los objetivos marcados como **propuestos** deben ser aprobados por el equipo antes de usarse como criterios definitivos.

| ID | Categoría | Requisito | Verificación |
|---|---|---|---|
| RNF-001 | Seguridad | Las operaciones internas deben requerir autenticación y respetar los permisos del rol del usuario. | Probar acceso permitido y denegado para cada rol. |
| RNF-002 | Privacidad | La consulta pública del estado de una reserva debe requerir su código y el correo asociado; las respuestas no deben revelar datos de otras reservas. | Probar credenciales correctas e incorrectas y verificar la respuesta. |
| RNF-003 | Integridad | El sistema debe impedir reservas con fechas inválidas o solapadas para la misma habitación. | Pruebas automatizadas de fechas inválidas, solapamiento y fechas contiguas. |
| RNF-004 | Usabilidad | Las pantallas públicas y del personal deben poder utilizarse en móvil y escritorio. | Revisión visual en anchos de 360 px y 1366 px. |
| RNF-005 | Mantenibilidad | Los cambios deben incluir pruebas automatizadas pertinentes y pasar el workflow de CI antes de integrarse a `main`. | Revisar el resultado de GitHub Actions en el Pull Request. |
| RNF-006 | Rendimiento | **Propuesto:** las consultas públicas de disponibilidad deben responder en menos de 3 segundos en el entorno de evaluación. | Medir varias consultas con datos de prueba; acordar carga y ambiente antes de aceptar el umbral. |

## Notas

- No se fija aquí un objetivo de disponibilidad mensual porque el proyecto no define todavía un entorno de producción ni un acuerdo de servicio.
- Los requisitos deben revisarse cuando se acuerden las reglas de temporadas, cancelación y alcance final de la entrega.
