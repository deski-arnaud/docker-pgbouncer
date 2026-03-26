#!/bin/bash
# Cross-compile pgbouncer for Linux x86_64 using Docker

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_DIR="${SCRIPT_DIR}/build-linux-x86_64"
DOCKER_IMAGE="pgbouncer:linux-x86_64-build"

echo "Building pgbouncer for Linux x86_64..."
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "ERROR: Docker is not installed. Please install Docker first."
    exit 1
fi

# Ensure submodule is initialised
if [ ! -f "$SCRIPT_DIR/pgbouncer/autogen.sh" ]; then
    echo "Initialising git submodules..."
    git -C "$SCRIPT_DIR" submodule update --init --recursive
fi

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Build Docker image
echo "[1/3] Building Docker image..."
docker build \
    --platform=linux/x86_64 \
    -t "$DOCKER_IMAGE" \
    "$SCRIPT_DIR"

# Run Docker container and extract build artifacts
echo "[2/3] Running build in Docker container..."
CONTAINER_ID=$(docker create --platform=linux/x86_64 "$DOCKER_IMAGE")

echo "[3/3] Extracting build artifacts..."
docker cp "$CONTAINER_ID:/usr/local/bin/pgbouncer" "$OUTPUT_DIR/pgbouncer"
docker rm "$CONTAINER_ID"

# Display results
echo ""
echo "✓ Build completed successfully!"
echo ""
echo "Output directory: $OUTPUT_DIR"
echo ""
echo "Binary information:"
file "$OUTPUT_DIR/pgbouncer"
ls -lh "$OUTPUT_DIR/pgbouncer"

# Test binary (if possible)
if command -v readelf &> /dev/null; then
    echo ""
    echo "ELF architecture details:"
    readelf -h "$OUTPUT_DIR/pgbouncer" | grep -E "Class|Machine|Version|Type"
fi

echo ""
echo "To use the binary:"
echo "  - Copy $OUTPUT_DIR/pgbouncer to your Linux x86_64 system"
echo "  - Ensure dependencies are installed: libevent, openssl, c-ares"
echo ""

