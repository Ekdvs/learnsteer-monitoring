"# learnsteer-monitoring" 
# Local testing only. The backend runs on your machine with `go run`.
services:
  postgres:
    image: postgres:17-alpine
    environment:
      POSTGRES_USER: learnsteer
      POSTGRES_PASSWORD: learnsteer
      POSTGRES_DB: learnsteer
    ports: ["127.0.0.1:5433:5432"]

  prometheus:
    build: ./prometheus
    environment:
      METRICS_TOKEN: local-test-token
    volumes:
      - ./prometheus/prometheus.local.yml:/etc/prometheus/prometheus.yml:ro
    extra_hosts: ["host.docker.internal:host-gateway"]
    ports: ["127.0.0.1:9090:9090"]

  grafana:
    build: ./grafana
    environment:
      PROMETHEUS_HOST: prometheus
      PROMETHEUS_PORT: "9090"
      GF_SECURITY_ADMIN_PASSWORD: admin
      GF_SMTP_ENABLED: "true"
      GF_SMTP_HOST: mailpit:1025
    ports: ["127.0.0.1:3001:3000"] # 3000 is left free for your frontend
    depends_on: [prometheus]

  # Catches alert emails locally; nothing is really sent.
  mailpit:
    image: axllent/mailpit
    ports: ["127.0.0.1:8025:8025"]