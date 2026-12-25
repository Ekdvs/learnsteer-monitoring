#!/bin/sh
set -eu

if [ -z "${METRICS_TOKEN:-}" ]; then
  echo "ERROR: METRICS_TOKEN is missing"
  exit 1
fi

mkdir -p /etc/prometheus/secrets

printf '%s' "$METRICS_TOKEN" \
  > /etc/prometheus/secrets/metrics_token

chmod 600 /etc/prometheus/secrets/metrics_token

exec /bin/prometheus \
  --config.file=/etc/prometheus/prometheus.yml \
  --storage.tsdb.path=/prometheus \
  --storage.tsdb.retention.time=15d \
  --web.listen-address=0.0.0.0:9090
