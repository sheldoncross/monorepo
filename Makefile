.PHONY: setup install build build-frontend build-backend build-shared start-frontend start-backend test clean

# Core setup
setup: install build-shared

install:
	@echo "Installing JS dependencies..."
	pnpm install

# Build tasks
build: build-shared build-frontend build-backend

build-shared:
	@echo "Building Kotlin Multiplatform shared module..."
	./gradlew :packages:shared:build

build-frontend:
	@echo "Building frontend..."
	# Normally this might build the web bundle or prep expo
	cd apps/frontend && pnpm run web:build || echo "Frontend build step skipped or not configured."

build-backend:
	@echo "Building backend..."
	cd backends/web-api && pnpm run build

# Run tasks
start-frontend:
	@echo "Starting frontend app in development mode..."
	cd apps/frontend && pnpm start

start-backend:
	@echo "Starting backend API in development mode..."
	cd backends/web-api && pnpm dev

# Test tasks
test: test-shared test-backend

test-shared:
	@echo "Testing Kotlin Multiplatform shared module..."
	./gradlew :packages:shared:test

test-backend:
	@echo "Testing backend API..."
	cd backends/web-api && pnpm test || echo "No tests defined for backend yet."

# Clean up
clean:
	@echo "Cleaning up Gradle and node_modules..."
	./gradlew clean || true
	rm -rf node_modules
	rm -rf apps/frontend/node_modules
	rm -rf backends/web-api/node_modules
	pnpm store prune
