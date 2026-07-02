FROM alpine:3.24 AS base
RUN apk update && apk add --no-cache nodejs redis
WORKDIR /app

FROM emirce/bullstudio:latest AS bullstudio

# RUNNER SETUP
FROM base AS runner
RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 bullstudio
USER bullstudio
COPY --from=bullstudio /app/apps/standalone/ ./apps/standalone/
COPY --from=bullstudio /app/node_modules/ ./node_modules/
COPY --chown=bullstudio:nodejs run.sh .
RUN chmod +x run.sh

ARG REDIS_SECRET="bullstudio"
ENV REDIS_SECRET=${REDIS_SECRET}
ENV REDIS_URL=redis://:${REDIS_SECRET}@localhost:6379
ENV NODE_ENV=production
ENV HOST=0.0.0.0
EXPOSE 4000 6379
VOLUME /data
ENTRYPOINT ["/app/run.sh"]