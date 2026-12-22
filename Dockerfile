# syntax=docker/dockerfile:1
FROM golang:1.26.9-alpine AS builder
ENV GO111MODULE=on \
    CGO_ENABLED=0 \
    GOOS=linux \
    GOPROXY=${GOPROXY}

WORKDIR /build

COPY go.mod go.sum ./
RUN --mount=type=cache,target=/go/pkg/mod \
    go mod download

COPY . .

RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    go build -o review-service ./cmd/review-service

FROM alpine:3.22

COPY --from=builder /build/review-service /

ENTRYPOINT ["/review-service"]
