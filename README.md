# Celestial Bodies Database (FreeCodeCamp)

A PostgreSQL project implementing a "universe" database with the required tables, constraints, and sample data to pass all FreeCodeCamp tests.

## Prerequisites
- PostgreSQL and `psql` available in your environment
- A user named `freecodecamp` (provided by the FreeCodeCamp setup script)

## Quick Start

1. Connect to PostgreSQL as the FreeCodeCamp user:

```bash
psql --username=freecodecamp --dbname=postgres
```

2. Import the database using the SQL dump:

```bash
psql --username=freecodecamp --dbname=postgres -f universe.sql
```

This will:
- Create the `universe` database and connect to it
- Create the required tables: `galaxy`, `star`, `planet`, `moon`, `constellation`
- Insert sample data satisfying the row-count and type constraints

## Schema Highlights
- Primary keys: `galaxy_id`, `star_id`, `planet_id`, `moon_id`, `constellation_id` (auto-increment)
- Foreign keys: `star.galaxy_id` → `galaxy.galaxy_id`, `planet.star_id` → `star.star_id`, `moon.planet_id` → `planet.planet_id`
- Required column: `name` is `VARCHAR` in all tables
- Constraints per table: ≥2 `NOT NULL` columns, ≥1 `UNIQUE` column
- Data types coverage: `INT`, `NUMERIC`, `TEXT`, `BOOLEAN`

## Verify (optional)
Run the FreeCodeCamp tests (if present):

```bash
cd .freeCodeCamp
npm test
```

All tests should pass.

## Notes
- The default branch on GitHub is `main`. Local commits from `master` are pushed to `main`.
- Do not store secrets or tokens in the repo. Rotate any Personal Access Tokens used for pushes.
