
FROM grafana/grafana:12.2.0

ENV GF_AUTH_ANONYMOUS_ENABLED=false
ENV GF_USERS_DEFAULT_THEME=dark
ENV GF_ANALYTICS_REPORTING_ENABLED=false
ENV GF_SERVER_HTTP_ADDR=0.0.0.0
ENV GF_SERVER_HTTP_PORT=3000
ENV GF_USERS_ALLOW_SIGN_UP=false
ENV ALERT_EMAIL=ekdvsampath02@gmail.com

COPY provisioning/ /etc/grafana/provisioning/
COPY dashboards/ /var/lib/grafana/dashboards/

EXPOSE 3000
