#!/bin/sh

valkey-server --appendonly yes --maxmemory-policy noeviction --dir /data --requirepass "$VALKEY_PASSWORD" --daemonize yes
exec node /app/apps/standalone/dist/server/production.js
