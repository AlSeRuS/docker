FROM nginx

COPY nginx.conf /etc/nginx/
COPY server.c /
COPY start.sh /

RUN apt update &&  \
    apt install -y gcc &&  \
    apt install -y spawn-fcgi &&  \
    apt install -y libfcgi-dev &&  \
    chmod +x /start.sh

CMD ["bash", "./start.sh"]