FROM docker.io/library/caddy:2.11.9-builder-alpine@sha256:9b3b78b3c3217d80a9c3b1ed0bef225f88a08b13b6ab49d2acb9c25236ce2d8b AS builder

COPY modules.txt /tmp/modules.txt

RUN set -eu; \
    set --; \
    while read -r module module_id; do \
        [ -n "$module" ] || continue; \
        set -- "$@" --with "$module"; \
    done < /tmp/modules.txt; \
    xcaddy build "$CADDY_VERSION" "$@" \
        --output /usr/bin/caddy

FROM docker.io/library/caddy:2.11.9-alpine@sha256:003a97808e781aa9f7e75cc2f43d34d461099031faf5e20faefb9f61126836f0

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
