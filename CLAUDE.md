# [Project Name] — Claude Code Guide

<!-- 
  Copy this file into each sub-project folder and fill in the blanks:
  - drgt-devices-system/CLAUDE.md
  - fleet-management-system/CLAUDE.md
  - fleet-management-system-frontend/CLAUDE.md
  - flms-mobileapp/CLAUDE.md
  - speed-limit-service-fastpi/CLAUDE.md
-->

## Role in the Platform
[One sentence: what this sub-project does and who depends on it]

Example:
- fleet-management-system: "Core backend API. All 3 frontends (web, mobile, admin) depend on this."
- speed-limit-service-fastpi: "Standalone microservice called by FMS for speed zone enforcement."

---

## Tech Stack
- **Language:** [Python 3.x / Node.js / etc.]
- **Framework:** [FastAPI / Express / React Native / etc.]
- **Database:** [PostgreSQL / MongoDB / etc.]
- **Key libraries:** [list main ones]
- **Test runner:** [pytest / jest / etc.]

---

## Commands

```bash
# Start dev server
[command]

# Run all tests
[command]

# Run single test file
[command]

# Lint
[command]

# Build / compile
[command]
```

---

## Project Structure

```
src/
├── api/          # Route handlers / controllers
├── models/       # Data models / schemas
├── services/     # Business logic
├── repositories/ # DB queries (injected into services)
├── middleware/   # Auth, validation, error handling
└── tests/        # Mirrors src/ structure
```

---

## Code Patterns to Follow

**Service layer example (Python/FastAPI):**
```python
# ✅ Services receive injected repo, never instantiate DB directly
class VehicleService:
    def __init__(self, repo: VehicleRepository):
        self.repo = repo
        self.logger = logging.getLogger(__name__)

    def get_active_vehicles(self, fleet_id: str) -> list[Vehicle]:
        self.logger.info("Fetching active vehicles", extra={"fleet_id": fleet_id})
        return self.repo.find_by_fleet_and_status(fleet_id, status="active")
```

**Route handler example:**
```python
# ✅ Handlers are thin — validate input, call service, return response
@router.get("/vehicles/{fleet_id}")
async def get_vehicles(fleet_id: str, service: VehicleService = Depends()):
    return service.get_active_vehicles(fleet_id)
```

---

## Testing Approach

```python
# ✅ Mock injected dependencies — never hit real DB in unit tests
def test_get_active_vehicles_returns_only_active():
    mock_repo = Mock(spec=VehicleRepository)
    mock_repo.find_by_fleet_and_status.return_value = [vehicle_fixture]

    service = VehicleService(repo=mock_repo)
    result = service.get_active_vehicles("fleet-123")

    assert len(result) == 1
    mock_repo.find_by_fleet_and_status.assert_called_once_with("fleet-123", status="active")
```

---

## Environment Variables

```bash
# Required — copy .env.example to .env and fill in
DATABASE_URL=
SECRET_KEY=
[other vars]
```

Never commit `.env`. Always update `.env.example` when adding a new variable.

---

## Key Interfaces with Other Projects

[Describe what this project exposes or consumes]

Examples:
- "Exposes REST API on port 8000. Consumed by FMSFE and MOB."
- "Calls FMS /api/vehicles endpoint to validate fleet membership."
- "Publishes location events to Redis channel `vehicle.location`."

---

## Known Patterns / Decisions

[Document any non-obvious architectural decisions made]

Example:
- "Pagination is cursor-based (not offset) because fleet lists can be very large."
- "Speed zone checks are async — fire and forget, result stored in DB."
- "Auth tokens expire in 7 days; refresh tokens in 30 days."
