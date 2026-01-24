FROM alpine:3.21

COPY requirements.txt /requirements.txt

RUN apk add --no-cache py3-pip bash dumb-init \
    && pip3 install --break-system-packages -r /requirements.txt

ADD entrypoint.sh /
ADD healthcheck.sh /

ENTRYPOINT ["dumb-init", "/entrypoint.sh"]

HEALTHCHECK --interval=30s --timeout=10s --retries=3 CMD /healthcheck.sh
