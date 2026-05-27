# Thin wrapper around the upstream Blinko image.
#
# Pin Blinko by changing the tag below, for example:
#   docker.io/blinkospace/blinko:1.8.7
ARG BLINKO_IMAGE=docker.io/blinkospace/blinko:latest
FROM ${BLINKO_IMAGE}

COPY entrypoint.sh /render-entrypoint.sh
RUN chmod +x /render-entrypoint.sh

ENTRYPOINT ["/render-entrypoint.sh"]
CMD ["/usr/local/bin/dumb-init", "--", "/bin/sh", "-c", "./start.sh"]
