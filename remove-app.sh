#!/bin/bash

echo "Removing application..."

docker compose down -v

docker network rm app-network 2>/dev/null

echo "Application removed."
