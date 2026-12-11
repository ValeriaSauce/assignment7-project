FROM fedora:latest

RUN dnf -y upgrade --refresh && \
    dnf -y install httpd shadow-utils util-linux && \
    dnf clean all

RUN mkdir -p /structure && \
    chmod 777 /structure && \
    (id sync >/dev/null 2>&1 || useradd sync) && \
    useradd collin && \
    runuser -u sync -- mkdir /structure/sync-work && \
    runuser -u nobody -- mkdir /structure/nobody-work

RUN echo "Containers are easy!" > /var/www/html/index.html

EXPOSE 80

ENTRYPOINT /usr/sbin/httpd -DFOREGROUND
