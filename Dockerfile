FROM ghcr.io/dockhippie/alpine:3.23@sha256:e9d0c7f6eb2f0334307338c6c8f844953c83cdf096173a101ab3567850b25dc9
ENTRYPOINT [""]

# renovate: datasource=npm depName=valid-json-cli
ENV VALIDJSON_VERSION=1.4.1

RUN apk update && \
  apk upgrade && \
  apk add nodejs yarn && \
  yarn global add valid-json-cli@${VALIDJSON_VERSION} && \
  rm -rf /var/cache/apk/*
