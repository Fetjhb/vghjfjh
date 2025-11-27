#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if [ -f frontend/package.json ]; then
  (cd frontend && npm install)
fi

if [ -f backend/pom.xml ]; then
  (cd backend && ./mvnw install)
fi

echo "Среда и зависимости подготовлены"
