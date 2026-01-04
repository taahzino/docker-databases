#!/bin/sh
set -e

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

docker run --rm \
  -v global_mysql_data:/v_mysql \
  -v global_postgres_data:/v_postgres \
  -v global_mongo_data:/v_mongo \
  -v "$(pwd)/backups:/backup" \
  alpine sh -c "
    tar -czf /backup/mysql_$TIMESTAMP.tar.gz -C /v_mysql . &&
    tar -czf /backup/postgres_$TIMESTAMP.tar.gz -C /v_postgres . &&
    tar -czf /backup/mongo_$TIMESTAMP.tar.gz -C /v_mongo .
  "

echo '✅ Backup completed:' $TIMESTAMP
