#!/bin/bash

# Build and deploy the portfolio website using Docker.

PROJECT_DIR="/home/ubuntu/linux-fundamentals-project"
CONTAINER_NAME="mysite-container"
IMAGE_NAME="mysite:1.0"

cd "$PROJECT_DIR" || {
    echo "Error: Project directory not found." >&2
    exit 1
}

if ! docker build -t "$IMAGE_NAME" .; then
    echo "Error: Docker image build failed." >&2
    exit 2
fi

if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
    docker rm -f "$CONTAINER_NAME" || exit 3
fi

if ! docker run -d --name "$CONTAINER_NAME" \
    --restart unless-stopped -p 80:80 "$IMAGE_NAME"; then
    echo "Error: Container deployment failed." >&2
    exit 4
fi

for attempt in {1..5}; do
    echo "Health check attempt $attempt of 5..."

    if "$PROJECT_DIR/scripts/healthcheck.sh"; then
        echo "Deployment completed successfully."
        exit 0
    fi

    sleep 2
done

echo "Error: Website health check failed after 5 attempts." >&2
exit 5
