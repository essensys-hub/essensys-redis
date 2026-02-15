FROM essensyshub/essensys-base:raspberry.2026.02

RUN apk add --no-cache redis

COPY redis.conf /etc/redis/redis.conf

RUN mkdir -p /data && chown redis:redis /data

EXPOSE 6379

VOLUME ["/data", "/etc/redis"]

CMD ["redis-server", "/etc/redis/redis.conf"]
