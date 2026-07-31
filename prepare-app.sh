#!/bin/bash

echo "Preparing application..."

docker network create app-network 2>/dev/null

docker volume create mysql-data 2>/dev/null

echo "Preparation complete."
