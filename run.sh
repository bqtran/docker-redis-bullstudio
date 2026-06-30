#!/bin/sh

redis-server --appendonly yes --maxmemory-policy noeviction --dir /data --daemonize yes
exec node /app/apps/standalone/dist/server/production.js
