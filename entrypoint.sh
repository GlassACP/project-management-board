#!/bin/bash
set -e

# Esperar a que PostgreSQL esté listo
echo "Waiting for PostgreSQL to start..."
while ! pg_isready -h db -p 5432 -U postgres > /dev/null 2>&1; do
sleep 1
done

echo "PostgreSQL is ready!"

# Eliminar servidor anterior si existe
rm -f /app/tmp/pids/server.pid

# Ejecutar el comando principal
exec "$@"