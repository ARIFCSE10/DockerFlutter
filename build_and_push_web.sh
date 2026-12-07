#!/bin/bash

# Default clean to false
CLEAN=false

# Check for --clean flag
if [ "$1" == "--clean" ]; then
  CLEAN=true
fi

# Get flutter version from file
FLUTTER_VERSION=$(cat flutterVersion.txt)
IMAGE_NAME="abudujana74/flutter:$FLUTTER_VERSION-web"

# Build the docker image
docker buildx build --platform linux/amd64,linux/arm64 -t $IMAGE_NAME -f Dockerfile.web --build-arg flutterVersion=$FLUTTER_VERSION --push .

# Clean up if --clean flag is set
if [ "$CLEAN" = true ]; then
  echo "Cleaning up builder cache..."
  docker buildx prune -f
fi