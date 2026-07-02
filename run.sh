#!/bin/sh

redis-server --appendonly yes --maxmemory-policy noeviction --dir /data --requirepass "$REDIS_SECRET" --daemonize yes
exec node /app/apps/standalone/dist/server/production.js
