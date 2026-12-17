FROM nginx:alpine

RUN apk upgrade --no-cache \
 && sed -i -E '/^user /d; s#^pid .*#pid /tmp/nginx.pid;#' /etc/nginx/nginx.conf \
 && sed -i -E 's/listen( +)80;/listen\18080;/; s/listen( +)\[::\]:80;/listen\1[::]:8080;/' /etc/nginx/conf.d/default.conf \
 && chown -R nginx:nginx /var/cache/nginx /usr/share/nginx/html

COPY --chown=nginx:nginx index.html style.css script.js /usr/share/nginx/html/

USER nginx

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -q --spider http://127.0.0.1:8080/ || exit 1
