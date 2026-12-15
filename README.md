# Sistema de Gestión Hotelera SUMAQ

SUMAQ es un MVP para administrar operaciones hoteleras desde una consola para el personal y una web pública para huéspedes. La arquitectura actual usa una API REST con FastAPI, PostgreSQL y dos interfaces web estáticas servidas con Nginx.

> El MVP vigente se encuentra en `mvp_SGH/`. Este README documenta esa versión; no las instrucciones antiguas de PHP/XAMPP.

## Funcionalidades

### Huéspedes

- Consultar habitaciones disponibles por fechas y cantidad de personas.
- Enviar una solicitud de reserva.
- Consultar el estado de una solicitud con su código y correo electrónico.

### Personal del hotel

- Iniciar sesión con roles de administrador, recepción, caja y limpieza.
- Administrar tipos y habitaciones.
- Revisar, confirmar y cancelar reservas.
- Registrar check-in y check-out.
- Consultar estadías, cargos y saldos; registrar pagos y consumos.
- Gestionar tareas de operación de habitaciones.

## Tecnologías

- Python 3.12 y FastAPI.
- PostgreSQL y SQLAlchemy async.
- Alembic para migraciones.
- HTML y JavaScript para las interfaces.
- Nginx y Docker Compose para el entorno local.
- Pytest, Ruff y GitHub Actions para calidad y pruebas.

## Estructura principal

```text
mvp_SGH/
├── apps/
│   ├── api/              # API, módulos, migraciones y pruebas
│   ├── web-personal/     # Consola para el personal
│   └── web-huespedes/    # Consulta y solicitud pública de reservas
├── infra/docker/         # Docker Compose
└── .env.example          # Plantilla de configuración
docs/                     # Requisitos, historias, sprints y pruebas
tests/features/           # Escenarios Gherkin
.github/workflows/        # CI y validación del repositorio
```

## Inicio local con Docker

Requiere Docker Desktop con Docker Compose.

1. Desde la raíz del repositorio, crea la configuración local:

   ```powershell
   Copy-Item .\mvp_SGH\.env.example .\mvp_SGH\.env
   ```

2. Edita `mvp_SGH/.env` y reemplaza los valores `CHANGE_ME`. No uses valores de ejemplo en producción ni subas el archivo `.env`.

3. Inicia los servicios:

   ```powershell
   Set-Location .\mvp_SGH\infra\docker
   docker compose --env-file ..\..\.env up --build -d
   ```

   La API aplica las migraciones al iniciar.

4. Carga los datos iniciales una sola vez:

   ```powershell
   docker compose --env-file ..\..\.env exec api python -m scripts.seed
   ```

   La contraseña de las cuentas iniciales es el valor local que configuraste en `SEED_PASSWORD`. No se publica una contraseña predeterminada.

5. Abre las interfaces:

   - Consola del personal: <http://localhost:8083>
   - Web pública de huéspedes: <http://localhost:8082>

Para detener los servicios sin borrar la base de datos:

```powershell
docker compose --env-file ..\..\.env down
```

## Pruebas y calidad

La suite del API se ejecuta desde `mvp_SGH/apps/api`:

```powershell
python -m pip install -r requirements.lock pytest aiosqlite ruff openapi-spec-validator
python -m pytest -q
```

El workflow `ci.yml` ejecuta Ruff, las pruebas, la validación del contrato OpenAPI y el build Docker en Pull Requests y pushes a `main`. Publica la imagen del API en GHCR únicamente al hacer push a `main`.

Los escenarios Gherkin están en `tests/features/reservas.feature`. Actualmente el workflow de Gherkin comprueba que el archivo exista; todavía no ejecuta esos escenarios con un runner.

## Reglas de negocio iniciales

- Una tarifa especial aplica a las noches dentro de su rango; los rangos se interpretan como inicio incluido y fin excluido.
- No se permite más de una tarifa especial para la misma habitación en noches solapadas.
- Las reservas conservan el precio acordado al crearse.
- Una reserva puede cancelarse antes del check-in. Con 48 horas o más de anticipación no se aplica penalidad; con menos de 48 horas se cobra el 50% de la primera noche.
- No se puede cancelar después del check-in ni una estadía finalizada.

El detalle y las limitaciones de estas reglas se documentan en [Reglas de negocio](docs/requirements/business-rules.md).

## Documentación

- [Requerimientos de usuario](docs/requirements/user-requirements.md)
- [Actores](docs/requirements/actors.md)
- [Requisitos funcionales](docs/requirements/functional.md)
- [Requisitos no funcionales](docs/requirements/non-functional.md)
- [Épicas](docs/requirements/epics.md)
- Historias: [HU-011](docs/user-stories/HU-011.md), [HU-013](docs/user-stories/HU-013.md), [HU-016](docs/user-stories/HU-016.md)
- [Product Backlog](docs/product-backlog/backlog.md)
- Planificación: [Sprint 01](docs/sprint-planning/sprint-01.md), [Sprint 02](docs/sprint-planning/sprint-02.md)
- Calidad: [INVEST](docs/quality/INVEST.md), [DOR](docs/quality/DOR.md), [DOD](docs/quality/DOD.md)
- Pruebas: [Plan de pruebas](docs/testing/test-plan.md), [Matriz de trazabilidad](docs/testing/traceability-matrix.md)

**Equipo de Desarrollo & Roles**

| Integrante | Rol en el Proyecto | Módulo a Cargo |
| :--- | :--- | :--- |
| **Jhosep Rodrigo Arocutipa Mamani** | Líder Técnico / Backend Dev | Arquitectura Base, Autenticación y Módulo de Reservas |
| **Hugo Antonio Ordoño Quispe** | Scrum Master / Analista Funcional | Módulo de Huéspedes y Estadía (Check-in / Check-out) |
| **Ronald Alexander Huaman Huanca** | Product Owner / Frontend Dev | Módulo de Habitaciones, Tarifas e Interfaz Vue.js |
| **Marco Antonio Mamani Murillo** | QA / DBA / Developer | Módulo de Pagos, Reportes, Base de Datos y Pruebas |
| **Silvana Beatriz Cabana Yupanquio** | Reviewer | Docente Revisor del respositorio |



## Estado

El repositorio contiene un MVP académico. Las reglas tarifarias y de cancelación están documentadas como decisiones iniciales; requieren pruebas y desarrollo para considerarse implementadas.
