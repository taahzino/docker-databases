#!/bin/sh
set -e

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

docker exec global_mysql \
  mysqldump -uroot --all-databases > backups/mysql_dump_$TIMESTAMP.sql

docker exec global_postgres \
  pg_dumpall -U postgres > backups/postgres_dump_$TIMESTAMP.sql

docker exec global_mongodb \
  mongodump --archive > backups/mongo_dump_$TIMESTAMP.archive

echo "✅ Logical backups created"
