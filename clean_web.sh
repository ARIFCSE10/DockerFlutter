#!/bin/bash

echo "Cleaning up builder cache..."
docker buildx prune -f