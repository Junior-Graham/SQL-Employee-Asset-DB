-- ============================================================
-- IT Employee & Asset Management — Analysis Queries
-- Author: Junior Graham
-- Description: Real-world SQL queries an IT analyst would run
--              to monitor assets, support tickets, and staff.
-- ============================================================


-- ──────────────────────────────────────────────────────────────
-- QUERY 1: List all active employees with their department name
-- WHY: HR and IT both need a clean employee directory
-- ──────────────────────────────────────────────────────────────
SELECT
    e.emp_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.job_title,
    d.dept_name,
    d.location,
    e.hire_date
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.is_active = 1
ORDER BY d.dept_name, e.last_name;


-- ──────────────────────────────────────────────────────────────
-- QUERY 2: Show every employee and their assigned assets
-- WHY: IT needs to know who has what device at all times
-- ──────────────────────────────────────────────────────────────
SELECT
    e.first_name || ' ' || e.last_name AS employee,
    e.job_title,
    a.asset_tag,
    a.asset_type,
    a.manufacturer || ' ' || a.model AS device,
    aa.assigned_date,
    aa.assigned_by
FROM asset_assignments aa
JOIN employees e ON aa.emp_id   = e.emp_id
JOIN assets    a ON aa.asset_id = a.asset_id
WHERE aa.returned_date IS NULL
ORDER BY e.last_name;


-- ──────────────────────────────────────────────────────────────
-- QUERY 3: Count assets by type and status
-- WHY: Quick inventory summary for IT management reports
-- ──────────────────────────────────────────────────────────────
SELECT
    asset_type,
    status,
    COUNT(*) AS total
FROM assets
GROUP BY asset_type, status
ORDER BY asset_type, status;


-- ──────────────────────────────────────────────────────────────
-- QUERY 4: Assets with expired or soon-expiring warranties
-- WHY: Proactively flag devices before they go out of coverage
-- ──────────────────────────────────────────────────────────────
SELECT
    asset_tag,
    asset_type,
    manufacturer || ' ' || model AS device,
    warranty_expiry,
    status,
    CASE
        WHEN warranty_expiry < DATE('now')             THEN 'EXPIRED'
        WHEN warranty_expiry < DATE('now', '+90 days') THEN 'Expiring Soon'
        ELSE 'OK'
    END AS warranty_status
FROM assets
WHERE warranty_expiry < DATE('now', '+90 days')
ORDER BY warranty_expiry;


-- ──────────────────────────────────────────────────────────────
-- QUERY 5: Ticket count by category and priority
-- WHY: Shows where the most common IT issues are coming from
-- ──────────────────────────────────────────────────────────────
SELECT
    category,
    priority,
    COUNT(*) AS ticket_count
FROM ticket_log
GROUP BY category, priority
ORDER BY category, 
    CASE priority
        WHEN 'Critical' THEN 1
        WHEN 'High'     THEN 2
        WHEN 'Medium'   THEN 3
        WHEN 'Low'      THEN 4
    END;


-- ──────────────────────────────────────────────────────────────
-- QUERY 6: Technician performance — tickets resolved per tech
-- WHY: Helps managers track workload and resolution efficiency
-- ──────────────────────────────────────────────────────────────
SELECT
    assigned_tech,
    COUNT(*)                                          AS total_assigned,
    SUM(CASE WHEN status = 'Resolved' THEN 1 ELSE 0 END) AS resolved,
    SUM(CASE WHEN status = 'Open'
          OR status = 'In Progress'   THEN 1 ELSE 0 END) AS still_open,
    ROUND(
        100.0 * SUM(CASE WHEN status = 'Resolved' THEN 1 ELSE 0 END)
        / COUNT(*), 1
    ) AS resolution_rate_pct
FROM ticket_log
GROUP BY assigned_tech
ORDER BY resolved DESC;


-- ──────────────────────────────────────────────────────────────
-- QUERY 7: Average resolution time per category (in days)
-- WHY: SLA tracking — are certain issue types taking too long?
-- ──────────────────────────────────────────────────────────────
SELECT
    category,
    COUNT(*)                                                        AS resolved_tickets,
    ROUND(AVG(JULIANDAY(closed_date) - JULIANDAY(opened_date)), 2) AS avg_days_to_resolve
FROM ticket_log
WHERE status = 'Resolved'
GROUP BY category
ORDER BY avg_days_to_resolve DESC;


-- ──────────────────────────────────────────────────────────────
-- QUERY 8: Employees with NO assigned assets
-- WHY: Flag staff who may need equipment (e.g. new hires)
-- ──────────────────────────────────────────────────────────────
SELECT
    e.emp_id,
    e.first_name || ' ' || e.last_name AS employee,
    e.job_title,
    d.dept_name,
    e.hire_date
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.is_active = 1
  AND e.emp_id NOT IN (
      SELECT DISTINCT emp_id
      FROM asset_assignments
      WHERE returned_date IS NULL
  )
ORDER BY e.hire_date;


-- ──────────────────────────────────────────────────────────────
-- QUERY 9: All open and in-progress tickets with full details
-- WHY: The daily IT team work queue — what still needs action
-- ──────────────────────────────────────────────────────────────
SELECT
    t.ticket_ref,
    e.first_name || ' ' || e.last_name  AS reported_by,
    d.dept_name,
    t.category,
    t.priority,
    t.status,
    t.opened_date,
    t.assigned_tech,
    COALESCE(a.manufacturer || ' ' || a.model, 'N/A') AS related_asset
FROM ticket_log t
JOIN employees   e ON t.emp_id   = e.emp_id
JOIN departments d ON e.dept_id  = d.dept_id
LEFT JOIN assets a ON t.asset_id = a.asset_id
WHERE t.status IN ('Open', 'In Progress')
ORDER BY
    CASE t.priority
        WHEN 'Critical' THEN 1
        WHEN 'High'     THEN 2
        WHEN 'Medium'   THEN 3
        WHEN 'Low'      THEN 4
    END;


-- ──────────────────────────────────────────────────────────────
-- QUERY 10: Department-level ticket volume summary
-- WHY: Shows which departments generate the most IT requests
-- ──────────────────────────────────────────────────────────────
SELECT
    d.dept_name,
    COUNT(t.ticket_id) AS total_tickets,
    SUM(CASE WHEN t.status = 'Resolved'    THEN 1 ELSE 0 END) AS resolved,
    SUM(CASE WHEN t.status = 'Open'
          OR t.status = 'In Progress'       THEN 1 ELSE 0 END) AS open
FROM departments d
JOIN employees   e ON d.dept_id  = e.dept_id
JOIN ticket_log  t ON e.emp_id   = t.emp_id
GROUP BY d.dept_name
ORDER BY total_tickets DESC;
