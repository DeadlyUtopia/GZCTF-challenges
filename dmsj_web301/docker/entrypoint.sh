#!/bin/bash

set -e

# Initialize MariaDB data directory if needed
if [ ! -d "/var/lib/mysql/mysql" ]; then
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi

# Start MariaDB in background
mysqld_safe --datadir=/var/lib/mysql &

# Wait for MariaDB to be ready
sleep 5

# Create flag.php with environment variable
cat > /var/www/html/flag.php <<EOF
<?php
\$flag = '$(printf "%s" "${GZCTF_FLAG:-flag{not_found_flag}}")';
?>
EOF

# Set MySQL root password if not already set
mysqladmin -u root password "${MYSQL_ROOT_PASSWORD:-root}" 2>/dev/null || true

# Create database and tables
mysql -u root -p"${MYSQL_ROOT_PASSWORD:-root}" -e "
CREATE DATABASE IF NOT EXISTS \`${APP_DB:-sds}\`;
USE \`${APP_DB:-sds}\`;
CREATE TABLE IF NOT EXISTS \`sds_user\` (
  \`id\` int(11) NOT NULL AUTO_INCREMENT,
  \`sds_username\` varchar(255) DEFAULT NULL,
  \`sds_password\` varchar(255) DEFAULT NULL,
  PRIMARY KEY (\`id\`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
" || echo "Database already initialized"

# Update database host if needed
sed -i "s/\$mysqlhost=\"localhost\"/\$mysqlhost=\"127.0.0.1\"/g" /var/www/html/conn.php

# Start Apache in foreground
apache2-foreground