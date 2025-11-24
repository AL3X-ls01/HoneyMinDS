# Usamos una imagen base de Ubuntu 20.04
FROM ubuntu:20.04
LABEL author="HoneyMind Project - CTF Edition"
ENV DEBIAN_FRONTEND=noninteractive

# 1. INSTALACIÓN
# Paso 1: Actualizar
RUN apt-get update

# Paso 2: Instalar herramientas base (mas ligeras)
RUN apt-get install -y sudo nano rsyslog supervisor

# Paso 3: Instalar servicios pesados (uno por uno para guardar progreso)
RUN apt-get install -y openssh-server
RUN apt-get install -y vsftpd
RUN apt-get install -y apache2
RUN apt-get install -y postgresql

# 2. CONFIGURACIONES BASE
RUN mkdir /var/run/sshd
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN mkdir -p /var/run/vsftpd/empty
RUN sed -i 's/anonymous_enable=NO/anonymous_enable=NO/' /etc/vsftpd.conf
RUN sed -i 's/local_enable=YES/local_enable=YES/' /etc/vsftpd.conf
RUN sed -i 's/#write_enable=YES/write_enable=YES/' /etc/vsftpd.conf
RUN echo "allow_writeable_chroot=YES" >> /etc/vsftpd.conf
RUN echo "ftp_invitado" >> /etc/vsftpd.userlist

# 3. WEB Y BD
COPY index.html /var/www/html/index.html
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf
COPY setup_postgres.sh /setup_postgres.sh
RUN chmod +x /setup_postgres.sh
RUN /setup_postgres.sh
RUN echo "listen_addresses = '*'" >> /etc/postgresql/12/main/postgresql.conf
RUN echo "host    all             dbuser          0.0.0.0/0               md5" >> /etc/postgresql/12/main/pg_hba.conf

# 4. CTF SETUP
COPY setup_ctf.sh /setup_ctf.sh
RUN chmod +x /setup_ctf.sh
RUN /setup_ctf.sh

# 5. CONFIGURACIÓN DE ARRANQUE Y LOGS
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# --- ¡CAMBIO IMPORTANTE AQUÍ! ---
COPY boot.sh /boot.sh
RUN chmod +x /boot.sh
# --------------------------------

EXPOSE 21 22 80 5432

# En lugar de iniciar supervisor directo, iniciamos nuestro script de arranque

CMD ["/boot.sh"]
