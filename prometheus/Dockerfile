
FROM prom/prometheus:v3.5.0

COPY prometheus.yml /etc/prometheus/prometheus.yml

USER root

RUN mkdir -p /etc/prometheus/secrets \
    && chown -R nobody:nobody /etc/prometheus/secrets

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

USER nobody

ENTRYPOINT ["/entrypoint.sh"]
