.PHONY: test

install:
	@if ! command -v bun &> /dev/null; then \
		echo "bun is not installed"; \
		curl -fsSL https://bun.sh/install | bash; \
	fi
	@echo "Installing dependencies..."
	@bun install
	@echo "Installing test dependencies..."
	@cd test && bun install; \

test:
	@if [ ! -d "test/node_modules" ]; then \
		@echo "Installing test dependencies..."; \
		@cd test && bun install --legacy-peer-deps; \
	fi
	@echo "Starting test server..."
	@cd test && bun run dev

clean:
	@rm -rf node_modules test/node_modules

test/build:
	@echo "Building test app..."
	@cd test && bun run build
