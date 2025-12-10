# Damn Vulnerable SCA - Go Dockerfile
# Contains deliberately vulnerable Go base image and packages
# DO NOT USE IN PRODUCTION!

# Vulnerable base images
FROM golang:1.16.5-alpine as builder
# golang:1.16.5 contains known vulnerabilities

LABEL maintainer="SCAGoat Team"
LABEL description="Vulnerable Go application for SCA testing"
LABEL warning="DO NOT USE IN PRODUCTION"

# Install vulnerable system packages
RUN apk add --no-cache \
    git \
    ca-certificates \
    # Vulnerable musl libc
    musl=1.2.2-r0 \
    # Vulnerable libcrypto
    libcrypto1.1=1.1.1k-r0 \
    libssl1.1=1.1.1k-r0

WORKDIR /app

# Copy Go module files
COPY go-app/go.mod ./
COPY go-app/go.sum* ./

# Download vulnerable dependencies
RUN go mod download

# Copy source code
COPY go-app/*.go ./

# Build with vulnerable dependencies
RUN CGO_ENABLED=0 GOOS=linux go build -o main .

# ============================================
# Runtime stage with vulnerable base
# ============================================
FROM alpine:3.12
# alpine:3.12 has multiple CVEs in base packages

RUN apk add --no-cache \
    ca-certificates \
    # Older busybox with potential issues
    busybox=1.31.1-r21

WORKDIR /app

# Copy binary from builder
COPY --from=builder /app/main .

# Vulnerable environment variables
ENV GIN_MODE=debug
ENV GO_ENV=development

# Expose port
EXPOSE 8080

# Run vulnerable application
CMD ["./main"]
