FROM certbot/certbot:latest

COPY certbot-dns-selectel-api-v2-master /tmp/plugin
COPY selectel.ini /etc/letsencrypt/selectel.ini

RUN pip install --upgrade pip setuptools && \
    pip install zope.interface zope.component certbot requests && \
    pip install /tmp/plugin && \
    rm -rf /tmp/plugin

WORKDIR /etc/letsencrypt
