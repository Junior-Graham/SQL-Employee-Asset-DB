-- ============================================================
-- IT Employee & Asset Management Database
-- Author: Junior Graham
-- ============================================================

DROP TABLE IF EXISTS ticket_log;
DROP TABLE IF EXISTS asset_assignments;
DROP TABLE IF EXISTS assets;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    dept_name TEXT NOT NULL UNIQUE,
    location  TEXT NOT NULL,
    manager   TEXT
);

CREATE TABLE employees (
    emp_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name  TEXT NOT NULL,
    email      TEXT NOT NULL UNIQUE,
    job_title  TEXT NOT NULL,
    dept_id    INTEGER NOT NULL,
    hire_date  TEXT NOT NULL,
    is_active  INTEGER DEFAULT 1,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE assets (
    asset_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    asset_tag       TEXT NOT NULL UNIQUE,
    asset_type      TEXT NOT NULL,
    manufacturer    TEXT NOT NULL,
    model           TEXT NOT NULL,
    serial_number   TEXT NOT NULL UNIQUE,
    purchase_date   TEXT NOT NULL,
    warranty_expiry TEXT NOT NULL,
    status          TEXT DEFAULT 'Available'
);

CREATE TABLE asset_assignments (
    assignment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    asset_id      INTEGER NOT NULL,
    emp_id        INTEGER NOT NULL,
    assigned_date TEXT NOT NULL,
    returned_date TEXT,
    assigned_by   TEXT NOT NULL,
    notes         TEXT,
    FOREIGN KEY (asset_id) REFERENCES assets(asset_id),
    FOREIGN KEY (emp_id)   REFERENCES employees(emp_id)
);

CREATE TABLE ticket_log (
    ticket_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    ticket_ref      TEXT NOT NULL UNIQUE,
    emp_id          INTEGER NOT NULL,
    asset_id        INTEGER,
    category        TEXT NOT NULL,
    priority        TEXT NOT NULL,
    status          TEXT NOT NULL,
    opened_date     TEXT NOT NULL,
    closed_date     TEXT,
    assigned_tech   TEXT NOT NULL,
    resolution_note TEXT,
    FOREIGN KEY (emp_id)   REFERENCES employees(emp_id),
    FOREIGN KEY (asset_id) REFERENCES assets(asset_id)
);

-- DEPARTMENTS
INSERT INTO departments (dept_name, location, manager) VALUES
    ('Information Technology', 'Building A - Floor 3', 'Marcus Webb'),
    ('Human Resources',        'Building B - Floor 1', 'Sandra Okafor'),
    ('Finance',                'Building A - Floor 2', 'Robert Chen'),
    ('Operations',             'Building C - Floor 1', 'Diana Reyes'),
    ('Marketing',              'Building B - Floor 2', 'James Patel');

-- EMPLOYEES
INSERT INTO employees (first_name, last_name, email, job_title, dept_id, hire_date, is_active) VALUES
    ('Junior',  'Graham',   'j.graham@company.com',   'System Administrator',    1, '2024-07-01', 1),
    ('Marcus',  'Webb',     'm.webb@company.com',      'IT Manager',              1, '2020-03-15', 1),
    ('Aisha',   'Thompson', 'a.thompson@company.com',  'Help Desk Technician',    1, '2023-01-10', 1),
    ('Sandra',  'Okafor',   's.okafor@company.com',    'HR Director',             2, '2018-06-01', 1),
    ('Carlos',  'Mendez',   'c.mendez@company.com',    'HR Coordinator',          2, '2022-09-15', 1),
    ('Robert',  'Chen',     'r.chen@company.com',      'Finance Director',        3, '2017-04-20', 1),
    ('Priya',   'Sharma',   'p.sharma@company.com',    'Financial Analyst',       3, '2023-07-01', 1),
    ('Diana',   'Reyes',    'd.reyes@company.com',     'Operations Manager',      4, '2019-11-05', 1),
    ('Kevin',   'Williams', 'k.williams@company.com',  'Operations Coordinator',  4, '2021-02-28', 1),
    ('James',   'Patel',    'j.patel@company.com',     'Marketing Director',      5, '2020-08-10', 1),
    ('Emily',   'Zhang',    'e.zhang@company.com',     'Marketing Specialist',    5, '2023-03-14', 1),
    ('Brian',   'Nguyen',   'b.nguyen@company.com',    'IT Support Specialist',   1, '2024-03-01', 1),
    ('Natalie', 'Brown',    'n.brown@company.com',     'Junior Developer',        1, '2024-01-15', 1),
    ('Samuel',  'Torres',   's.torres@company.com',    'Network Technician',      1, '2023-10-01', 1),
    ('Olivia',  'Jackson',  'o.jackson@company.com',   'Accountant',              3, '2021-06-30', 0);

-- ASSETS
INSERT INTO assets (asset_tag, asset_type, manufacturer, model, serial_number, purchase_date, warranty_expiry, status) VALUES
    ('AST-0001', 'Laptop',  'Lenovo',  'ThinkPad X1 Carbon', 'SN-LNV-001', '2023-01-15', '2026-01-15', 'Assigned'),
    ('AST-0002', 'Laptop',  'Dell',    'Latitude 5540',      'SN-DLL-002', '2022-06-01', '2025-06-01', 'Assigned'),
    ('AST-0003', 'Laptop',  'Apple',   'MacBook Pro 14',     'SN-APL-003', '2023-09-01', '2026-09-01', 'Assigned'),
    ('AST-0004', 'Laptop',  'HP',      'EliteBook 840 G9',   'SN-HP-004',  '2022-11-20', '2025-11-20', 'Assigned'),
    ('AST-0005', 'Desktop', 'Dell',    'OptiPlex 7090',      'SN-DLL-005', '2021-03-10', '2024-03-10', 'Assigned'),
    ('AST-0006', 'Desktop', 'Lenovo',  'ThinkCentre M90s',   'SN-LNV-006', '2023-11-01', '2026-11-01', 'Assigned'),
    ('AST-0007', 'Monitor', 'Dell',    'UltraSharp U27',     'SN-DLL-007', '2022-01-01', '2025-01-01', 'Assigned'),
    ('AST-0008', 'Monitor', 'LG',      '27UK850-W 4K',       'SN-LG-008',  '2022-01-01', '2025-01-01', 'Available'),
    ('AST-0009', 'Printer', 'HP',      'LaserJet Pro M404n', 'SN-HP-009',  '2021-09-01', '2024-09-01', 'Assigned'),
    ('AST-0010', 'Laptop',  'Lenovo',  'ThinkPad T14s',      'SN-LNV-010', '2024-04-01', '2027-04-01', 'Available'),
    ('AST-0011', 'Laptop',  'Dell',    'Latitude 3540',      'SN-DLL-011', '2020-04-01', '2023-04-01', 'Retired'),
    ('AST-0012', 'Laptop',  'HP',      'EliteBook 650 G9',   'SN-HP-012',  '2024-02-15', '2027-02-15', 'Assigned'),
    ('AST-0013', 'Phone',   'Apple',   'iPhone 15',          'SN-APL-013', '2024-03-01', '2026-03-01', 'Assigned'),
    ('AST-0014', 'Phone',   'Samsung', 'Galaxy S23',         'SN-SAM-014', '2023-05-01', '2025-05-01', 'Assigned'),
    ('AST-0015', 'Desktop', 'HP',      'ProDesk 600 G6',     'SN-HP-015',  '2021-07-15', '2024-07-15', 'In Repair');

-- ASSET ASSIGNMENTS
INSERT INTO asset_assignments (asset_id, emp_id, assigned_date, assigned_by, notes) VALUES
    (1,  1,  '2024-07-01', 'Marcus Webb',   'Primary laptop for Junior Graham'),
    (2,  3,  '2023-01-10', 'Marcus Webb',   'Help desk technician laptop'),
    (3,  10, '2023-09-01', 'Marcus Webb',   'MacBook for Marketing Director'),
    (4,  6,  '2022-11-20', 'Marcus Webb',   'Finance Director laptop'),
    (5,  8,  '2021-03-10', 'IT Admin',      'Operations Manager desktop'),
    (6,  13, '2024-01-15', 'Junior Graham', 'Desktop for junior developer'),
    (7,  1,  '2024-07-01', 'Marcus Webb',   'External monitor for sysadmin'),
    (9,  4,  '2021-09-01', 'IT Admin',      'Shared printer for HR floor'),
    (12, 12, '2024-03-01', 'Junior Graham', 'Laptop for IT support specialist'),
    (13, 12, '2024-03-01', 'Junior Graham', 'Phone for IT support specialist'),
    (14, 10, '2023-05-01', 'Marcus Webb',   'Phone for Marketing Director');

-- TICKET LOG
INSERT INTO ticket_log (ticket_ref, emp_id, asset_id, category, priority, status, opened_date, closed_date, assigned_tech, resolution_note) VALUES
    ('TKT-0001', 6,  4,    'Hardware',      'High',     'Resolved',    '2024-08-01', '2024-08-01', 'Junior Graham',  'Replaced faulty RAM. System stable.'),
    ('TKT-0002', 4,  9,    'Printer',       'Medium',   'Resolved',    '2024-08-03', '2024-08-04', 'Aisha Thompson', 'Reinstalled drivers. Queue cleared.'),
    ('TKT-0003', 11, 3,    'Software',      'Low',      'Resolved',    '2024-08-05', '2024-08-05', 'Junior Graham',  'Updated macOS and reinstalled app.'),
    ('TKT-0004', 8,  5,    'Network',       'High',     'Resolved',    '2024-08-06', '2024-08-07', 'Samuel Torres',  'Replaced NIC card. Reconnected to domain.'),
    ('TKT-0005', 5,  NULL, 'Account Access','Critical', 'Resolved',    '2024-08-08', '2024-08-08', 'Junior Graham',  'Reset AD password and unlocked account.'),
    ('TKT-0006', 7,  NULL, 'Software',      'Medium',   'Resolved',    '2024-08-10', '2024-08-12', 'Aisha Thompson', 'Reinstalled Office 365.'),
    ('TKT-0007', 9,  2,    'Network',       'High',     'Resolved',    '2024-08-18', '2024-08-19', 'Samuel Torres',  'VPN client reinstalled and reconfigured.'),
    ('TKT-0008', 1,  NULL, 'Account Access','Medium',   'Resolved',    '2024-08-20', '2024-08-20', 'Junior Graham',  'Created AD account and assigned permissions.'),
    ('TKT-0009', 13, 6,    'Hardware',      'High',     'Resolved',    '2024-09-05', '2024-09-06', 'Junior Graham',  'Replaced failing HDD with SSD. Re-imaged.'),
    ('TKT-0010', 3,  NULL, 'Network',       'Critical', 'Resolved',    '2024-09-10', '2024-09-10', 'Samuel Torres',  'Firewall rule updated.'),
    ('TKT-0011', 14, NULL, 'Software',      'Medium',   'Resolved',    '2024-09-12', '2024-09-13', 'Brian Nguyen',   'Reconfigured Outlook profile.'),
    ('TKT-0012', 7,  NULL, 'Software',      'Low',      'Resolved',    '2024-09-14', '2024-09-15', 'Aisha Thompson', 'Installed accounting software.'),
    ('TKT-0013', 12, 12,   'Software',      'Medium',   'In Progress', '2024-09-15', NULL,         'Brian Nguyen',   NULL),
    ('TKT-0014', 10, 13,   'Hardware',      'Low',      'Open',        '2024-09-18', NULL,         'Junior Graham',  NULL),
    ('TKT-0015', 2,  NULL, 'Network',       'High',     'Open',        '2024-09-20', NULL,         'Samuel Torres',  NULL);
