FROM alpine:3.23

RUN apk add --no-cache py3-pip bash dumb-init \
    && pip3 install --break-system-packages fs-watcher==1.0.11 pyasyncore

ADD entrypoint.sh /
ADD healthcheck.sh /

ENTRYPOINT ["dumb-init", "/entrypoint.sh"]

HEALTHCHECK --interval=30s --timeout=10s --retries=3 CMD /healthcheck.sh
