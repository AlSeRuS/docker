FROM nginx

COPY nginx.conf /etc/nginx/
COPY server.c /
COPY start.sh /

RUN apt update && \
    apt install -y gcc && \
    apt install -y spawn-fcgi && \
    apt install -y libfcgi-dev && \
    rm -rf /var/lib/apt/lists && \
    chmod +x /start.sh && \
    gcc -o webserver server.c -lfcgi

RUN chown -R nginx:nginx /etc/nginx/nginx.conf; \
    chown -R nginx:nginx /var/cache/nginx; \
    chown -R nginx:nginx /home; \
    chown -R nginx:nginx /webserver; \
    chown -R nginx:nginx /server.c; \
    chown -R nginx:nginx /start.sh; \
    touch /var/run/nginx.pid; \
    chown -R nginx:nginx /var/run/nginx.pid; \
    chmod u-s usr/bin/umount; \
    chmod u-s usr/bin/chsh; \
    chmod 255 usr/sbin/unix_chkpwd; \
    chmod u-s usr/bin/chfn; \
    chmod u-s usr/bin/gpasswd; \
    chmod u-s usr/bin/newgrp; \
    chmod u-s usr/bin/mount; \
    chmod 255 usr/bin/expiry; \
    chmod u-s usr/bin/su; \
    chmod u-s usr/bin/passwd; \
    chmod 255 usr/bin/chage

USER nginx

HEALTHCHECK --interval=5m --timeout=3s CMD curl -f http://localhost/ || exit 1

ENTRYPOINT ["./start.sh"]