# mattstaff.com justfile
set dotenv-load

# Development
dev-landing:
  pnpm --filter landing dev

dev-blog:
  pnpm --filter blog dev

dev-consulting:
  pnpm --filter consulting dev

# Building
build-all:
  pnpm --parallel --filter './apps/*' build

build app:
  pnpm --filter {{app}} build

# Deployment
deploy-landing:
  pnpm --filter landing build
  @echo "✓ Built apps/landing/dist"

deploy-blog:
  pnpm --filter blog build
  @echo "✓ Built apps/blog/dist"

# Utilities
clean:
  @echo "Cleaning build artifacts..."
  find . -name 'node_modules' -type d -prune -exec rm -rf '{}' +
  find . -name 'dist' -type d -prune -exec rm -rf '{}' +
  find . -name '.astro' -type d -prune -exec rm -rf '{}' +
  @echo "✓ Clean complete"

install:
  pnpm install

check:
  pnpm --parallel --filter './apps/*' run check

list:
  @just --list