
#!/usr/bin/env bash
set -Eeuo pipefail

IMAGE_NAME="${IMAGE_NAME:-railway-linux-test}"
CONTAINER_NAME="railway-linux-smoke-$$"

cleanup() {
    docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true
}

trap cleanup EXIT

if ! command -v docker >/dev/null 2>&1; then
    echo "[FAIL] Docker is not installed."
    exit 1
fi

echo "[TEST] Building Docker image..."

docker build -t "$IMAGE_NAME" .

echo "[TEST] Starting container..."

docker run -d \
    --name "$CONTAINER_NAME" \
    "$IMAGE_NAME"

echo "[TEST] Waiting for startup..."

sleep 2

STATUS=$(docker inspect \
    -f '{{.State.Status}}' \
    "$CONTAINER_NAME")

if [[ "$STATUS" != "running" ]]; then
    docker logs "$CONTAINER_NAME" || true
    echo "[FAIL] Container is not running."
    exit 1
fi

echo "[TEST] Running environment tester..."

docker exec "$CONTAINER_NAME" \
    /usr/local/bin/railway-test

echo ""
echo "[PASS] Docker smoke test successful."
