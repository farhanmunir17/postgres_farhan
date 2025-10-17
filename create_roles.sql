-- Pastikan kamu login sebagai user postgres (superuser)

-- ===========================================
-- 1. User: backend_dev (CRUD semua tabel)
-- ===========================================
CREATE ROLE backend_dev LOGIN PASSWORD 'backendpass';

-- Izinkan connect ke database
GRANT CONNECT ON DATABASE postgres TO backend_dev;

-- Izinkan akses ke schema SALAM
GRANT USAGE ON SCHEMA SALAM TO backend_dev;

-- Izinkan CRUD (Create, Read, Update, Delete)
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO backend_dev;

-- Jika nanti ada tabel baru, otomatis dapat hak akses juga
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO backend_dev;


-- ===========================================
-- 2. User: bi_dev (read-only)
-- ===========================================
CREATE ROLE bi_dev LOGIN PASSWORD 'bipass';
GRANT CONNECT ON DATABASE postgres TO bi_dev;
GRANT USAGE ON SCHEMA SALAM TO bi_dev;
GRANT SELECT ON ALL TABLES IN SCHEMA SALAM TO bi_dev;

-- Untuk tabel baru di masa depan
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT SELECT ON TABLES TO bi_dev;


-- ===========================================
-- 3. User: data_engineer (developer penuh)
-- ===========================================
CREATE ROLE data_engineer LOGIN PASSWORD 'engineerpass';
GRANT CONNECT ON DATABASE postgres TO data_engineer;

-- Akses penuh ke schema SALAM (termasuk CREATE)
GRANT USAGE, CREATE ON SCHEMA SALAM TO data_engineer;

-- CRUD semua tabel
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO data_engineer;

-- Untuk tabel baru di masa depan
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO data_engineer;
