#!/bin/bash

# 1. Recrear directorios de logs si no existen (porque el volumen los borró)
mkdir -p /var/log/supervisor
mkdir -p /var/log/apache2
mkdir -p /var/log/postgresql
mkdir -p /var/log/apt

# 2. Asignar permisos correctos para que los servicios puedan escribir
# Postgres necesita ser dueño de su carpeta
chown -R postgres:postgres /var/log/postgresql
# Apache necesita permisos
chown -R root:adm /var/log/apache2

# 3. Preparar el archivo para rsyslog (Logs de SSH/FTP)
touch /var/log/auth.log
chown syslog:adm /var/log/auth.log
chmod 640 /var/log/auth.log

# 4. Iniciar Supervisor (El gestor principal)
exec /usr/bin/supervisord