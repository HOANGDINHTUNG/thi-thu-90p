#!/bin/sh
# Mục 4.1.3 – chạy PostgreSQL bằng image có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.
set -eu

# Tránh Git Bash đổi đường dẫn volume của container thành đường dẫn Windows.
export MSYS_NO_PATHCONV=1

docker volume create pgdata-thu >/dev/null
docker rm -f db-thu >/dev/null 2>&1 || true
docker run -d \
  --name db-thu \
  --restart unless-stopped \
  -e POSTGRES_DB=shoplite \
  -e POSTGRES_USER=shoplite \
  -e POSTGRES_PASSWORD=thu123 \
  -p 5433:5432 \
  -v pgdata-thu:/var/lib/postgresql/data \
  postgres:16-alpine
