.PHONY: deps audit lint test test-browser check

# Install the exact dependency tree from package-lock.json.
deps:
	npm ci

audit:
	node scripts/audit-dependencies.mjs

lint:
	npm run lint

# Builds first: the startup tests run against the bundle that ships.
test:
	npm test

# Starts the built plugin in Chromium; run after test, which builds main.js.
test-browser:
	npm run test:browser

check: audit lint test test-browser
