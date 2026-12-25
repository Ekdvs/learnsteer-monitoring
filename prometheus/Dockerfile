FROM prom/prometheus:v3.5.0

USER root

COPY prometheus.yml /etc/prometheus/prometheus.yml

RUN mkdir -p /etc/prometheus/secrets \
    && chown -R nobody:nobody /etc/prometheus/secrets

COPY --chmod=755 entrypoint.sh /entrypoint.sh

USER nobody

EXPOSE 9090

ENTRYPOINT ["/bin/sh", "/entrypoint.sh"]
