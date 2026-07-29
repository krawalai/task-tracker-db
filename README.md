# Task Tracker Database

A minimal PostgreSQL project that models a simple task-tracking system: users own projects, and projects contain tasks that can be assigned to users. Built as a first portfolio project to demonstrate schema design, constraints, and SQL querying.

## Entity relationship overview

```
users (1) ──< projects (1) ──< tasks >── (0..1) users
  │                                          (assigned_to)
  └── owner_id
```

- One **user** can own many **projects**.
- One **project** can have many **tasks**.
- One **task** belongs to exactly one project, and is optionally assigned to one user.

## Schema

| Table      | Columns                                                                                   |
|------------|--------------------------------------------------------------------------------------------|
| `users`    | `user_id` (PK), `username`, `email`, `created_at`                                          |
| `projects` | `project_id` (PK), `name`, `description`, `owner_id` (FK → users), `created_at`             |
| `tasks`    | `task_id` (PK), `project_id` (FK → projects), `assigned_to` (FK → users, nullable), `title`, `description`, `status` (`todo`/`in_progress`/`done`), `priority` (`low`/`medium`/`high`), `due_date`, `created_at`, `updated_at` |

Foreign keys cascade: deleting a user deletes their projects, deleting a project deletes its tasks. Unassigning a deleted user sets `assigned_to` to `NULL` instead of deleting the task.

## Files

| File          | Purpose                                                        |
|---------------|-----------------------------------------------------------------|
| `schema.sql`  | Creates types, tables, indexes, and an `updated_at` trigger      |
| `seed.sql`    | Inserts sample users, projects, and tasks                       |
| `queries.sql` | Example read queries (joins, filters, aggregates)                |

## Requirements

- PostgreSQL 13 or later
- `psql` command-line client (ships with PostgreSQL)

## Setup

1. Create a database:

   ```bash
   createdb task_tracker
   ```

2. Run the schema, then the seed data:

   ```bash
   psql -d task_tracker -f schema.sql
   psql -d task_tracker -f seed.sql
   ```

3. Try the example queries:

   ```bash
   psql -d task_tracker -f queries.sql
   ```

   Or open `queries.sql` and run individual statements interactively:

   ```bash
   psql -d task_tracker
   ```

## Example query

Task count by status per project:

```sql
SELECT p.name AS project_name, t.status, COUNT(*) AS task_count
FROM tasks t
JOIN projects p ON p.project_id = t.project_id
GROUP BY p.name, t.status
ORDER BY p.name, t.status;
```

## Possible extensions

- Add a `comments` table for per-task discussion
- Add `tags` with a many-to-many join table
- Add a view for "my open tasks" per user
- Wrap queries in a small script (Python/Node) to build a CLI or API on top

## License

MIT — see [LICENSE](LICENSE).
