# docker-pgbouncer

Docker image for a custom [pgbouncer](https://www.pgbouncer.org/) build with the **SNI-for-all** patch, based on Alpine Linux.

The pgbouncer source is tracked as a git submodule from [`deski-arnaud/pgbouncer`](https://github.com/deski-arnaud/pgbouncer) on the `sni_for_all` branch.

## Docker Hub

[`deskiarnaud/pgbouncer`](https://hub.docker.com/repository/docker/deskiarnaud/pgbouncer)

## Available Tags

| Tag | Description |
|-----|-------------|
| `latest` | Latest build from `main` branch |
| `vX.Y.Z` | Specific release |
| `sha-<short>` | Specific commit |

## Usage

```bash
docker run -d \
  -v /path/to/pgbouncer.ini:/etc/pgbouncer/pgbouncer.ini:ro \
  -p 5432:5432 \
  deskiarnaud/pgbouncer
```

## Building Locally

Clone with submodules:

```bash
git clone --recurse-submodules https://github.com/<your-org>/docker-pgbouncer.git
cd docker-pgbouncer
```

Build the image:

```bash
docker build -t pgbouncer .
```

## Cross-Compilation (macOS → Linux x86_64)

```bash
./cross-compile-linux.sh
```

The binary will be output to `build-linux-x86_64/pgbouncer`.

## GitHub Actions Secrets

To enable automatic publishing to Docker Hub, configure the following secrets in your repository:

| Secret | Description |
|--------|-------------|
| `DOCKERHUB_USERNAME` | Docker Hub username |
| `DOCKERHUB_TOKEN` | Docker Hub access token |
