#!/bin/sh
set -e

if [ -z "$1" ]; then
  echo "❌ Usage: ./scripts/restore-databases.sh <backup-folder>"
  echo "Example:"
  echo "  ./scripts/restore-databases.sh backups/logical_20260105_024512"
  exit 1
fi

DIR="$1"

echo "⚠️  Restoring from: $DIR"
echo "⚠️  Existing data will be overwritten"
sleep 2

echo "🔄 Restoring MySQL..."
cat "$DIR/mysql.sql" | docker exec -i global_mysql mysql -uroot

echo "🔄 Restoring PostgreSQL..."
cat "$DIR/postgres.sql" | docker exec -i global_postgres psql -U postgres

echo "🔄 Restoring MongoDB..."
cat "$DIR/mongo.archive" | docker exec -i global_mongodb mongorestore --drop --archive

echo "✅ Restore completed successfully"
