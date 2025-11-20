#!/bin/bash
set -e

pg_ctlcluster 12 main start
sleep 5

sudo -u postgres psql <<-EOSQL
    CREATE DATABASE honeydb;
    CREATE USER dbuser WITH PASSWORD 'dbpassword123';
    GRANT ALL PRIVILEGES ON DATABASE honeydb TO dbuser;
EOSQL

sudo -u postgres psql -d honeydb <<-EOSQL
    -- Tabla normal para despistar
    CREATE TABLE alumnos (id SERIAL, nombre TEXT, matricula TEXT);
    INSERT INTO alumnos (nombre, matricula) VALUES ('Juan Perez', 'A001'), ('Maria Lopez', 'A002');

    -- TABLA SECRETA (BANDERA 3)
    CREATE TABLE secretos_admin (id SERIAL, descripcion TEXT, valor TEXT);
    INSERT INTO secretos_admin (descripcion, valor) VALUES 
    ('Flag_BaseDatos', 'HM{FLAG_3_SQL_MASTER}'),
    ('Password_SysAdmin', 'SuperAdminPass!2025');
EOSQL

pg_ctlcluster 12 main stop