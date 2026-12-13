# Build a static executable for both AMD64 and ARM64 Kubernetes nodes.
FROM --platform=$BUILDPLATFORM golang:1.27.5-alpine AS build
ARG TARGETOS
ARG TARGETARCH
WORKDIR /src
COPY go.mod ./
COPY *.go ./
COPY LICENSE ./LICENSE
COPY static/ ./static/
RUN CGO_ENABLED=0 GOOS=${TARGETOS} GOARCH=${TARGETARCH} go build -trimpath -ldflags="-s -w" -o /out/devops-hub .

# Distroless static includes CA certificates and runs as an unprivileged user.
FROM gcr.io/distroless/static-debian13:nonroot
WORKDIR /app
COPY --from=build --chown=nonroot:nonroot /out/devops-hub /app/devops-hub
COPY --from=build --chown=nonroot:nonroot /src/static /app/static
COPY --from=build --chown=nonroot:nonroot /src/LICENSE /licenses/LICENSE
USER nonroot:nonroot
EXPOSE 8080
ENTRYPOINT ["/app/devops-hub"]
