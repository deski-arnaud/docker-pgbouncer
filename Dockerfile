# Stage 1: Build pgbouncer from source on Alpine
FROM alpine:3.21 AS builder

RUN apk add --no-cache \
    autoconf \
    automake \
    build-base \
    libevent-dev \
    openssl-dev \
    libtool \
    pkgconfig \
    pandoc

WORKDIR /build

COPY pgbouncer/ .

RUN ./autogen.sh

RUN ./configure \
    --prefix=/usr/local \
    --with-openssl

RUN make -j$(nproc)

RUN strip pgbouncer

# Stage 2: Minimal runtime image
FROM alpine:3.21

RUN apk add --no-cache \
    ca-certificates \
    libevent \
    openssl

COPY --from=builder /build/pgbouncer /usr/local/bin/pgbouncer

RUN addgroup -S pgbouncer && adduser -S -G pgbouncer pgbouncer

USER pgbouncer

EXPOSE 5432

ENTRYPOINT ["pgbouncer"]
CMD ["/etc/pgbouncer/pgbouncer.ini"]
