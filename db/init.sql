-- Shared: users
CREATE TABLE IF NOT EXISTS users (
    id            SERIAL PRIMARY KEY,
    username      VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role          VARCHAR(50) DEFAULT 'staff',
    created_at    TIMESTAMP DEFAULT NOW()
);

-- Default admin — password: changeme
-- Hash generated with bcrypt rounds=12
INSERT INTO users (username, password_hash, role)
VALUES ('admin', '$2b$12$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36G5Pcsl5nAIpuMMNRVr6lS', 'admin')
ON CONFLICT (username) DO NOTHING;

-- Attendance: job tracking
CREATE TABLE IF NOT EXISTS attendance_jobs (
    id           SERIAL PRIMARY KEY,
    user_id      INTEGER REFERENCES users(id),
    status       VARCHAR(50) DEFAULT 'pending',
    input_files  TEXT[],
    output_path  TEXT,
    created_at   TIMESTAMP DEFAULT NOW(),
    completed_at TIMESTAMP
);

-- Invoice: records
CREATE TABLE IF NOT EXISTS invoices (
    id             SERIAL PRIMARY KEY,
    invoice_number VARCHAR(50) UNIQUE NOT NULL,
    client_name    VARCHAR(200),
    client_gstin   VARCHAR(20),
    invoice_date   DATE,
    due_date       DATE,
    supply_state   VARCHAR(100),
    subtotal       NUMERIC(12,2),
    cgst_amount    NUMERIC(12,2),
    sgst_amount    NUMERIC(12,2),
    igst_amount    NUMERIC(12,2),
    tax_amount     NUMERIC(12,2),
    total          NUMERIC(12,2),
    gst_rate       NUMERIC(5,2),
    pdf_path       TEXT,
    created_by     INTEGER REFERENCES users(id),
    created_at     TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS invoice_line_items (
    id          SERIAL PRIMARY KEY,
    invoice_id  INTEGER REFERENCES invoices(id) ON DELETE CASCADE,
    description TEXT,
    hsn_code    VARCHAR(20),
    quantity    NUMERIC(10,2),
    rate        NUMERIC(12,2),
    amount      NUMERIC(12,2)
);

-- Billing: plans and milestones
CREATE TABLE IF NOT EXISTS billing_plans (
    id              SERIAL PRIMARY KEY,
    project_name    VARCHAR(200),
    total_value     NUMERIC(14,2),
    gst_rate        NUMERIC(5,2),
    retention_pct   NUMERIC(5,2),
    excel_path      TEXT,
    pdf_path        TEXT,
    created_by      INTEGER REFERENCES users(id),
    created_at      TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS billing_milestones (
    id          SERIAL PRIMARY KEY,
    plan_id     INTEGER REFERENCES billing_plans(id) ON DELETE CASCADE,
    milestone   VARCHAR(200),
    percent     NUMERIC(5,2),
    due_date    DATE,
    amount      NUMERIC(12,2),
    gst_amount  NUMERIC(12,2),
    retention   NUMERIC(12,2),
    net_payable NUMERIC(12,2),
    paid        BOOLEAN DEFAULT FALSE
);

-- GEM bidder: bid documents
CREATE TABLE IF NOT EXISTS gem_bids (
    id            SERIAL PRIMARY KEY,
    tender_id     VARCHAR(100),
    tender_title  VARCHAR(300),
    status        VARCHAR(50) DEFAULT 'draft',
    scope_analysis    TEXT,
    technical_proposal TEXT,
    compliance_checklist TEXT,
    price_justification TEXT,
    doc_path      TEXT,
    created_by    INTEGER REFERENCES users(id),
    created_at    TIMESTAMP DEFAULT NOW()
);
