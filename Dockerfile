FROM alpine:3.20
RUN apk add --no-cache ca-certificates curl unzip
WORKDIR /app
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh
RUN XRAY_VERSION=v26.11.9 && curl -fSL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/${XRAY_VERSION}/Xray-linux-64.zip && curl -fSL -o /tmp/xray.zip.dgst https://github.com/XTLS/Xray-core/releases/download/${XRAY_VERSION}/Xray-linux-64.zip.dgst && EXPECTED=$(grep -oE '\b[0-9a-f]{64}\b' /tmp/xray.zip.dgst | head -1) && ACTUAL=$(sha256sum /tmp/xray.zip | awk '{print $1}') && [ "$EXPECTED" = "$ACTUAL" ] && unzip -o /tmp/xray.zip xray -d /usr/local/bin/ && chmod +x /usr/local/bin/xray && rm -f /tmp/xray.zip /tmp/xray.zip.dgst
EXPOSE 8080
CMD ["/app/entrypoint.sh"]
