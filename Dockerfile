cat << 'EOF' > /homelab/core/caddy/Dockerfile
FROM caddy:builder-alpine AS builder

ARG H=github.com
ARG U1=lucaslorentz
ARG R1=caddy-docker-proxy/v2
ARG U2=caddy-dns
ARG R2=cloudns

RUN xcaddy build \
    --with ${H}/${U1}/${R1} \
    --with ${H}/${U2}/${R2}

FROM caddy:alpine

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

CMD ["caddy", "docker-proxy"]
EOF

