#!/bin/sh
set -e

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

docker exec global_mysql \
  mysqldump -uroot --all-databases > backups/logical/mysql.sql

docker exec global_postgres \
  pg_dumpall -U postgres > backups/logical/postgres.sql

docker exec global_mongodb \
  mongodump --archive > backups/logical/mongo.archive

echo "✅ Logical backups created"
