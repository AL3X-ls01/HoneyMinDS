#!/bin/bash

# 1. Crear Usuario 'estudiante' (Bajos Privilegios)
useradd -m -s /bin/bash estudiante
echo "estudiante:student123" | chpasswd

# 2. Crear Usuario 'admin_sys' (Altos Privilegios)
useradd -m -s /bin/bash admin_sys
echo "admin_sys:SuperAdminPass!2025" | chpasswd
usermod -aG sudo admin_sys

# 3. Configurar FTP (Usuario invitado con acceso limitado)
useradd -m ftp_invitado
echo "ftp_invitado:ftp_guest_2025" | chpasswd
mkdir -p /home/ftp_invitado/ftp/pub
chown nobody:nogroup /home/ftp_invitado/ftp
echo "HM{FLAG_1_FTP_DISCOVERED}" > /home/ftp_invitado/ftp/pub/flag1.txt
echo "Pista: El usuario de SSH es 'estudiante'. Su contraseña es 'student' + tres digitos." > /home/ftp_invitado/ftp/pub/pista_ssh.txt

# 4. Configurar Banderas y Pistas en SSH
# Bandera 2 en el home del estudiante
echo "HM{FLAG_2_SSH_ENTRY}" > /home/estudiante/user_flag.txt
chown estudiante:estudiante /home/estudiante/user_flag.txt

# Bandera Final en el home del admin (Solo root o admin pueden leerla)
echo "HM{FLAG_FINAL_ROOT_ACCESS}" > /root/root_flag.txt
chmod 700 /root/root_flag.txt

# 5. SEGURIDAD Y LOGS (Lo más importante)
# Restringimos el acceso a los logs. Solo root y el grupo 'adm' pueden verlos.

# --- ¡CORRECCIÓN AQUÍ! ---
# Creamos el archivo manualmente para que exista antes de cambiarle permisos
touch /var/log/auth.log
chown syslog:adm /var/log/auth.log
# -------------------------

chown root:adm /var/log
chmod 750 /var/log
chmod 740 /var/log/auth.log