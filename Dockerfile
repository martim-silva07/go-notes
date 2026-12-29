# Stage 1: Build
FROM golang:1.26.8-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build \
    -trimpath \
    -ldflags="-s -w" \
    -o /go-notes-app .

# Stage 2: Runtime
FROM alpine:3.22

RUN apk --no-cache add ca-certificates \
    && addgroup -S appgroup \
    && adduser -S appuser -G appgroup

WORKDIR /app

COPY --from=builder /go-notes-app ./go-notes-app

RUN chown -R appuser:appgroup /app

USER appuser

EXPOSE 8080

CMD ["./go-notes-app"]
