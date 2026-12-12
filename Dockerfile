# The simulator's image. Build context is the repo root:   docker build -t plant-sim-ai-datacenter .
# (docker compose up --build does this; the release workflow builds it for amd64 and arm64.)

# build on the runner's own platform: the output is plain JS (prebuilt native addons ship for every arch), and
# running npm under QEMU for arm64 crashes with "Illegal instruction"
FROM --platform=$BUILDPLATFORM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund
COPY . .

FROM node:22-alpine
# the release this image belongs to (the release workflow passes it); the page header shows it
ARG SIM_VERSION=
ENV SIM_VERSION=${SIM_VERSION}
ENV NODE_ENV=production \
    UI_PORT=8080 \
    PROTOCOL_PORT=502 \
    DCGM_PORT=9400 \
    PROM_PORT=9090 \
    REDFISH_PORT=80 \
    SLURM_PORT=6820 \
    STATE_FILE=/data/config.json
WORKDIR /app
COPY --from=build /app ./
RUN mkdir -p /data && chown node:node /data
USER node
VOLUME /data
# 8080 config UI + control API · 502 Modbus TCP · 9400 dcgm-exporter · 9090 Prometheus · 80 Redfish · 6820 slurmrestd
# (502 and 80 as non-root: compose sets net.ipv4.ip_unprivileged_port_start=0)
EXPOSE 8080 502 9400 9090 80 6820
HEALTHCHECK --interval=15s --timeout=3s --start-period=10s CMD wget -qO- http://127.0.0.1:8080/api/health >/dev/null || exit 1
CMD ["node", "src/main.mjs"]
