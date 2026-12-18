# Unvanquished dedicated server from the official release zip (engine: GPL; assets: free licences).
FROM debian:trixie-slim AS fetch
ARG UNV_VERSION=0.56.2
ARG UNV_SHA512=4d453e2991f433fe49aa0f767c842298dc71691640beb4d905ef9984fb9cdc08078dd037bdb35662800c9546dcf1234453a850f1164ca42e2521474c1fa70830
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl unzip && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL -o /unv.zip "https://github.com/Unvanquished/Unvanquished/releases/download/v${UNV_VERSION}/unvanquished_${UNV_VERSION}.zip" && \
    echo "${UNV_SHA512}  /unv.zip" | sha512sum -c - && \
    mkdir /src && unzip -q /unv.zip -d /src && rm /unv.zip && find /src -maxdepth 3 | sort | head -60 && \
    D=$(dirname "$(find /src -name linux-amd64.zip | head -n1)") && echo "tree: $D" && \
    mkdir -p /out && unzip -q "$D/linux-amd64.zip" -d /out && cp -r "$D/pkg" /out/pkg && \
    rm -f /out/daemon /out/daemon-tty && \
    ls -la /out && du -sh /out/*

FROM debian:trixie-slim
LABEL org.opencontainers.image.title="Unvanquished dedicated server" \
      org.opencontainers.image.source="https://github.com/danpowell88/unvanquished-server"
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates && rm -rf /var/lib/apt/lists/* && \
    useradd -r -u 10001 -m -d /data -s /usr/sbin/nologin unv
COPY --from=fetch /out /opt/unvanquished
COPY entrypoint.sh /opt/entrypoint.sh
RUN chmod 755 /opt/entrypoint.sh
ENV PORT=27960 \
    CFG=server.cfg \
    EXTRA_ARGS=""
# /data: Unvanquished home path (config/server.cfg, logs, downloaded map paks, game data).
VOLUME ["/data"]
USER unv
WORKDIR /opt/unvanquished
EXPOSE 27960/udp
ENTRYPOINT ["/opt/entrypoint.sh"]
