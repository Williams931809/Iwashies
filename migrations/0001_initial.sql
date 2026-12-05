-- iWashies Cloudflare D1 initial schema
CREATE TABLE IF NOT EXISTS organizations(id TEXT PRIMARY KEY,name TEXT NOT NULL,currency TEXT NOT NULL DEFAULT 'NGN',created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS users(id TEXT PRIMARY KEY,email TEXT NOT NULL UNIQUE,password_hash TEXT NOT NULL,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS memberships(user_id TEXT NOT NULL,organization_id TEXT NOT NULL,role TEXT NOT NULL CHECK(role IN ('owner','manager','staff','driver')),PRIMARY KEY(user_id,organization_id));
CREATE TABLE IF NOT EXISTS customers(id TEXT PRIMARY KEY,organization_id TEXT NOT NULL,name TEXT NOT NULL,phone TEXT,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS orders(id TEXT PRIMARY KEY,organization_id TEXT NOT NULL,customer_id TEXT NOT NULL,status TEXT NOT NULL DEFAULT 'Received',total_minor INTEGER NOT NULL DEFAULT 0,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS garments(id TEXT PRIMARY KEY,organization_id TEXT NOT NULL,order_id TEXT NOT NULL,description TEXT NOT NULL,quantity INTEGER NOT NULL DEFAULT 1,unit_price_minor INTEGER NOT NULL DEFAULT 0,notes TEXT);
CREATE TABLE IF NOT EXISTS inventory(id TEXT PRIMARY KEY,organization_id TEXT NOT NULL,name TEXT NOT NULL,unit TEXT NOT NULL,quantity REAL NOT NULL DEFAULT 0,reorder_at REAL NOT NULL DEFAULT 0);
CREATE TABLE IF NOT EXISTS audit_logs(id TEXT PRIMARY KEY,organization_id TEXT NOT NULL,user_id TEXT,action TEXT NOT NULL,entity_id TEXT,created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE INDEX IF NOT EXISTS idx_orders_org ON orders(organization_id);
CREATE INDEX IF NOT EXISTS idx_customers_org ON customers(organization_id);
CREATE INDEX IF NOT EXISTS idx_inventory_org ON inventory(organization_id);