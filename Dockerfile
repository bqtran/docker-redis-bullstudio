FROM emirce/bullstudio:latest AS base
WORKDIR /app
COPY --chown=bullstudio:nodejs run.sh .
USER root
RUN apk add --no-cache redis && chmod +x run.sh
USER bullstudio

EXPOSE 4000 6379
VOLUME /data
ENTRYPOINT ["/app/run.sh"]