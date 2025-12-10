# Damn Vulnerable SCA - Makefile
# Build automation with vulnerable plugin patterns
# DO NOT USE IN PRODUCTION!

.PHONY: all build install clean test docker submodules download-vulns

# ============================================
# CONFIGURATION
# ============================================
PROJECT_NAME := damn-vulnerable-sca
VERSION := 2.0.0
DOCKER_REGISTRY := scagoat

# Vulnerable tool versions (intentionally old)
NODE_VERSION := 14.17.0
PYTHON_VERSION := 3.8.5
JAVA_VERSION := 8
GO_VERSION := 1.16.5

# ============================================
# DEFAULT TARGET
# ============================================
all: submodules install build

# ============================================
# INSTALL DEPENDENCIES
# ============================================
install: install-node install-python install-java install-go install-ruby install-php

install-node:
	@echo "Installing vulnerable Node.js dependencies..."
	cd . && npm install --legacy-peer-deps

install-python:
	@echo "Installing vulnerable Python dependencies..."
	cd python-app && pip install -r requirements.txt

install-java:
	@echo "Installing vulnerable Java dependencies..."
	cd backend && mvn dependency:resolve

install-go:
	@echo "Installing vulnerable Go dependencies..."
	cd go-app && go mod download

install-ruby:
	@echo "Installing vulnerable Ruby dependencies..."
	cd ruby-app && bundle install || true

install-php:
	@echo "Installing vulnerable PHP dependencies..."
	cd php-app && composer install || true

# ============================================
# BUILD TARGETS
# ============================================
build: build-node build-python build-java build-go

build-node:
	@echo "Building Node.js application..."
	npm run build || true

build-python:
	@echo "Building Python application..."
	cd python-app && python setup.py build || true

build-java:
	@echo "Building Java application..."
	cd backend && mvn package -DskipTests

build-go:
	@echo "Building Go application..."
	cd go-app && go build -o bin/vuln-app .

# ============================================
# DOCKER TARGETS
# ============================================
docker: docker-node docker-python docker-java docker-go

docker-node:
	docker build -f docker/Dockerfile.node -t $(DOCKER_REGISTRY)/vuln-node:$(VERSION) .

docker-python:
	docker build -f docker/Dockerfile.python -t $(DOCKER_REGISTRY)/vuln-python:$(VERSION) .

docker-java:
	docker build -f docker/Dockerfile.java -t $(DOCKER_REGISTRY)/vuln-java:$(VERSION) .

docker-go:
	docker build -f docker/Dockerfile.go -t $(DOCKER_REGISTRY)/vuln-go:$(VERSION) .

docker-all:
	docker build -f Dockerfile.vulnerable -t $(DOCKER_REGISTRY)/vuln-all:$(VERSION) .

docker-compose-up:
	docker-compose up -d

docker-compose-down:
	docker-compose down

# ============================================
# DOWNLOAD VULNERABLE ARTIFACTS
# ============================================
download-vulns: download-jars download-wheels

download-jars:
	@echo "Downloading vulnerable JAR files..."
	./vulnerable-archives/download-jars.sh

download-wheels:
	@echo "Downloading vulnerable Python wheel files..."
	./vulnerable-archives/download-wheels.sh

# ============================================
# GIT SUBMODULES
# ============================================
submodules:
	@echo "Initializing git submodules..."
	git submodule update --init --recursive

submodules-update:
	@echo "Updating git submodules..."
	git submodule update --remote --merge

# ============================================
# TESTING
# ============================================
test: test-node test-python test-java test-go

test-node:
	npm test || true

test-python:
	cd python-app && pytest || true

test-java:
	cd backend && mvn test || true

test-go:
	cd go-app && go test ./... || true

# ============================================
# SCA SCANNING
# ============================================
scan-npm:
	npm audit --json > reports/npm-audit.json || true

scan-python:
	pip-audit -r python-app/requirements.txt -o reports/pip-audit.json || true

scan-java:
	cd backend && mvn org.owasp:dependency-check-maven:check || true

scan-all: scan-npm scan-python scan-java
	@echo "SCA scanning complete. Check reports/ directory."

# ============================================
# CLEANUP
# ============================================
clean:
	rm -rf node_modules
	rm -rf python-app/__pycache__
	rm -rf python-app/*.egg-info
	rm -rf python-app/dist
	rm -rf python-app/build
	rm -rf backend/target
	rm -rf go-app/bin
	rm -rf vulnerable-archives/jars/*
	rm -rf vulnerable-archives/wheels/*
	rm -rf .gradle
	rm -rf .m2

clean-docker:
	docker rmi $(DOCKER_REGISTRY)/vuln-node:$(VERSION) || true
	docker rmi $(DOCKER_REGISTRY)/vuln-python:$(VERSION) || true
	docker rmi $(DOCKER_REGISTRY)/vuln-java:$(VERSION) || true
	docker rmi $(DOCKER_REGISTRY)/vuln-go:$(VERSION) || true

# ============================================
# HELP
# ============================================
help:
	@echo "Damn Vulnerable SCA - Makefile Targets"
	@echo ""
	@echo "  all            - Install dependencies and build all"
	@echo "  install        - Install all package manager dependencies"
	@echo "  build          - Build all applications"
	@echo "  docker         - Build all Docker images"
	@echo "  download-vulns - Download vulnerable JAR/wheel files"
	@echo "  submodules     - Initialize git submodules"
	@echo "  test           - Run all tests"
	@echo "  scan-all       - Run SCA scans on all package managers"
	@echo "  clean          - Clean build artifacts"
	@echo "  help           - Show this help message"
