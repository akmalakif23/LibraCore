#!/usr/bin/env bash
set -eu
cd "$(git rev-parse --show-toplevel)"
sudo service mariadb start
if ! sudo mariadb -Nse 'SHOW DATABASES' | grep -qx libracore; then
  sudo mariadb -e "CREATE USER IF NOT EXISTS 'root'@'127.0.0.1' IDENTIFIED BY ''; GRANT ALL ON libracore.* TO 'root'@'127.0.0.1'; ALTER USER 'root'@'localhost' IDENTIFIED BY '';"
  # The supplied demo loans reference students absent from the supplied seed.
  sed 's/^SET FOREIGN_KEY_CHECKS = 1;/SET FOREIGN_KEY_CHECKS = 0;/' database/libracore.sql | sudo mariadb
fi
if ! curl -fsS http://localhost:8000/index.php >/dev/null 2>&1; then
  nohup php -S 0.0.0.0:8000 -t "$PWD" >/tmp/libracore-web.log 2>&1 </dev/null &
fi
