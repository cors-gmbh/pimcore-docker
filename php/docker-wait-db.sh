#!/bin/sh
set -e

until bin/console dbal:run-sql "SELECT 1" > /dev/null 2>&1; do
  (>&2 echo "Waiting for MySQL to be ready...")
  sleep 1
done
