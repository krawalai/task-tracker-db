-- =====================================================================
-- seed.sql
-- Task Tracker Database — sample data
--
-- Populates the tables created by schema.sql with a small, realistic
-- dataset so you can immediately try out queries.sql.
--
-- Run this after schema.sql.
-- =====================================================================

-- ---------------------------------------------------------------------
-- users
-- ---------------------------------------------------------------------
INSERT INTO users (username, email) VALUES
    ('alice',   'alice@example.com'),
    ('bob',     'bob@example.com'),
    ('carla',   'carla@example.com'),
    ('deepak',  'deepak@example.com');

-- ---------------------------------------------------------------------
-- projects
-- ---------------------------------------------------------------------
INSERT INTO projects (name, description, owner_id) VALUES
    ('Portfolio Website',  'Personal portfolio site to showcase projects', 1),
    ('Mobile Budget App',  'Cross-platform app for tracking personal expenses', 2),
    ('Data Pipeline Revamp', 'Rebuild the nightly ETL pipeline for reliability', 3);

-- ---------------------------------------------------------------------
-- tasks
-- ---------------------------------------------------------------------
INSERT INTO tasks (project_id, assigned_to, title, description, status, priority, due_date) VALUES
    (1, 1, 'Design homepage layout',        'Wireframe the landing page in Figma',        'done',        'medium', '2026-06-01'),
    (1, 1, 'Set up CI/CD',                  'Auto-deploy on push to main',                 'in_progress', 'high',   '2026-08-10'),
    (1, 4, 'Write About Me copy',           'Draft bio and skills section',                'todo',        'low',    '2026-08-15'),
    (2, 2, 'Design database schema',        'Model accounts, transactions, categories',    'done',        'high',   '2026-05-20'),
    (2, 2, 'Build login screen',            'Email/password auth with validation',         'in_progress', 'high',   '2026-08-05'),
    (2, 3, 'Add expense charts',            'Monthly spend breakdown by category',         'todo',        'medium', '2026-08-20'),
    (3, 3, 'Audit current pipeline',        'Document existing jobs and failure points',   'done',        'high',   '2026-06-15'),
    (3, 3, 'Migrate jobs to Airflow',       'Replace cron jobs with Airflow DAGs',          'in_progress', 'high',   '2026-08-01'),
    (3, NULL, 'Write pipeline runbook',     'On-call documentation for failures',          'todo',        'medium', '2026-08-25');
