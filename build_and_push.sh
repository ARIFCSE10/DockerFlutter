#!/bin/bash

# Default clean to false
CLEAN=false

# Check for --clean flag
if [ "$1" == "--clean" ]; then
  CLEAN=true
fi

# Get flutter version from file
FLUTTER_VERSION=$(cat flutterVersion.txt)
IMAGE_NAME="abudujana74/flutter:$FLUTTER_VERSION"

# Build the docker image
docker build -t $IMAGE_NAME -f Dockerfile.custom --build-arg flutterVersion=$FLUTTER_VERSION .

# Push the docker image
docker push $IMAGE_NAME

# Clean up if --clean flag is set
if [ "$CLEAN" = true ]; then
  echo "Cleaning up local image..."
  docker rmi $IMAGE_NAME
fi