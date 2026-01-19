#!/bin/bash


cat > /var/www/html/flag.php <<EOF
<?php
\$flag = '$(printf "%s" "${GZCTF_FLAG:-}")';
?>
EOF

/usr/local/sbin/php-fpm -D
exec nginx -g 'daemon off;'
