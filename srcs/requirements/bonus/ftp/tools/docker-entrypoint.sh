#!/bin/bash
set -e
FTP_PASSWORD=$(cat "$FTP_PASSWORD_FILE")
if ! id ftpuser >/dev/null 2>&1; then
  useradd -d /var/www/html -s /bin/bash -G www-data ftpuser
fi
echo "ftpuser:$FTP_PASSWORD" | chpasswd
cat > /etc/vsftpd.conf <<CONF
listen=YES
anonymous_enable=NO
local_enable=YES
write_enable=YES
local_root=/var/www/html
chroot_local_user=YES
allow_writeable_chroot=YES
pasv_enable=YES
pasv_min_port=30000
pasv_max_port=30009
pasv_address=127.0.0.1
seccomp_sandbox=NO
CONF
exec /usr/sbin/vsftpd /etc/vsftpd.conf
