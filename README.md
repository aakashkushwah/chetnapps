# ChetnaApps

Employee Automation Platform for Chetna Engineering — Attendance, Invoicing, Billing, GEM Bidding.

## Quick start

```bash
cp .env.example .env
# Fill in ANTHROPIC_API_KEY, DB_PASS, JWT_SECRET in .env
docker compose up --build
```

Open http://localhost:8080 — login with `admin` / `changeme`.

## Modules

| Module | URL | Description |
|--------|-----|-------------|
| Attendance | /attendance/ | Upload sheets → merged Excel |
| Invoice | /invoice/ | GST-compliant PDF invoices |
| Billing | /billing/ | Milestone payment schedules |
| GEM Bidder | /gem-bidder/ | AI-drafted tender documents |

## Stack

Python FastAPI · Java Spring Boot · PostgreSQL 16 · Nginx · Docker Compose
