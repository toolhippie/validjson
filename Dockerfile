FROM ghcr.io/dockhippie/alpine:3.25@sha256:78406472bb0912f70f3fb85fa8d86a61879a3865c09a75753e5fce86b5d7e298
ENTRYPOINT [""]

# renovate: datasource=npm depName=valid-json-cli
ENV VALIDJSON_VERSION=1.4.1

RUN apk update && \
  apk upgrade && \
  apk add nodejs yarn && \
  yarn global add valid-json-cli@${VALIDJSON_VERSION} && \
  rm -rf /var/cache/apk/*
