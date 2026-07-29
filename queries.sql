-- =====================================================================
-- queries.sql
-- Task Tracker Database — example queries
--
-- A handful of read queries that demonstrate joins, aggregation, and
-- filtering against the schema/seed data. Run these after schema.sql
-- and seed.sql.
-- =====================================================================

-- 1. All tasks for a given project, newest first
SELECT task_id, title, status, priority, due_date
FROM tasks
WHERE project_id = 1
ORDER BY created_at DESC;

-- 2. Task count grouped by status, per project
SELECT p.name AS project_name,
       t.status,
       COUNT(*) AS task_count
FROM tasks t
JOIN projects p ON p.project_id = t.project_id
GROUP BY p.name, t.status
ORDER BY p.name, t.status;

-- 3. Overdue tasks (due date passed, not yet done)
SELECT p.name AS project_name,
       t.title,
       t.due_date,
       u.username AS assigned_to
FROM tasks t
JOIN projects p ON p.project_id = t.project_id
LEFT JOIN users u ON u.user_id = t.assigned_to
WHERE t.due_date < CURRENT_DATE
  AND t.status <> 'done'
ORDER BY t.due_date;

-- 4. Everything currently assigned to a specific user
SELECT p.name AS project_name,
       t.title,
       t.status,
       t.priority,
       t.due_date
FROM tasks t
JOIN projects p ON p.project_id = t.project_id
JOIN users u ON u.user_id = t.assigned_to
WHERE u.username = 'alice'
ORDER BY t.due_date;

-- 5. Unassigned tasks across all projects
SELECT p.name AS project_name, t.title, t.priority, t.due_date
FROM tasks t
JOIN projects p ON p.project_id = t.project_id
WHERE t.assigned_to IS NULL;

-- 6. Each project's completion percentage
SELECT p.name AS project_name,
       ROUND(
           100.0 * COUNT(*) FILTER (WHERE t.status = 'done') / COUNT(*),
           1
       ) AS pct_complete
FROM projects p
JOIN tasks t ON t.project_id = p.project_id
GROUP BY p.name
ORDER BY pct_complete DESC;
