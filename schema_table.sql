-- Buat schema SALAM
CREATE SCHEMA SALAM AUTHORIZATION postgres;

-- Pindah ke schema SALAM
SET search_path TO SALAM;

-- Buat tabel mahasiswas
CREATE TABLE SALAM.mahasiswas (
    nim VARCHAR(10) PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    umur INT CHECK (umur >= 17)
);

-- Masukkan data untuk uji constraint
INSERT INTO SALAM.mahasiswas (nim, nama, email, umur)
VALUES ('11001', 'Farhan Munir', 'farhan@example.com', 21);
