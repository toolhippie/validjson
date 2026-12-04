FROM ghcr.io/dockhippie/alpine:3.25@sha256:59493a3994c133c59d818660976172b2b66547140629137e4a930d5d62a5da27
ENTRYPOINT [""]

# renovate: datasource=npm depName=valid-json-cli
ENV VALIDJSON_VERSION=1.4.1

RUN apk update && \
  apk upgrade && \
  apk add nodejs yarn && \
  yarn global add valid-json-cli@${VALIDJSON_VERSION} && \
  rm -rf /var/cache/apk/*
