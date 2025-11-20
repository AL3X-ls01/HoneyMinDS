#!/bin/bash

# Iniciar el servicio SSH
/usr/sbin/sshd -D &

# Iniciar el servicio FTP
/usr/sbin/vsftpd /etc/vsftpd.conf &

# Iniciar el servicio de Base de Datos
service mysql start &

# Iniciar el servicio HTTP en primer plano para mantener el contenedor corriendo
/usr/sbin/apache2ctl -D FOREGROUND