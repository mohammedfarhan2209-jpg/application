# DevOps Hub application

This repository is the single source of truth for the Go web application and its static UI. Deployment configuration and GitOps live in [application-devops-pipeline](https://github.com/mohammedfarhan2209-jpg/application-devops-pipeline).

## Run locally

```sh
go run .
```

The server listens on port 8080. Pages: `/home`, `/courses`, `/about`, and `/contact`. Kubernetes probes use `/healthz` and `/readyz`.

Run checks with `go test ./...` and `go vet ./...`.

## Container

```sh
docker build -t devops-hub:local .
docker run --rm -p 8080:8080 devops-hub:local
```

The multi-stage Dockerfile builds for AMD64 and ARM64 and runs as a non-root user in a minimal distroless image. The inherited Apache-2.0 license is preserved in [LICENSE](LICENSE).

## CI/CD

The GitHub Actions workflow validates source changes on pull requests and publishes a commit-SHA tagged multi-architecture image on pushes to `main`, then updates the separate GitOps repository. See the DevOps repository's README for the required repository variables and secrets.

![Website](static/images/golang-website.png)


