#!/bin/bash
set -e

echo "Deploying orthonu-epic (Epic CDS Hooks)..."

docker build -t orthonu-epic .

docker stop orthonu-epic 2>/dev/null || true
docker rm orthonu-epic 2>/dev/null || true

# keys/ directory holds RSA keypair — must exist on host before running
mkdir -p "$(pwd)/keys"

docker run -d \
  --name orthonu-epic \
  --network=host \
  --env-file .env \
  -v "$(pwd)/keys:/app/keys" \
  orthonu-epic

echo "Done — container 'orthonu-epic' running on port 3002"
