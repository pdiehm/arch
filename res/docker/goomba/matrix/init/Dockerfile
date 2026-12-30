FROM alpine:3.25.1

COPY init.sh /init/init.sh
RUN apk update && apk upgrade && apk add gettext
ENTRYPOINT /bin/sh /init/init.sh
