FROM nginxinc/nginx-unprivileged:stable-alpine
ARG VERSION=local
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --chown=101:101 site/ /usr/share/nginx/html/
RUN sed -i "s/__VERSION__/${VERSION}/g" /usr/share/nginx/html/index.html
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s CMD wget -qO- http://127.0.0.1:8080/healthz || exit 1
