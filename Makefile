.PHONY: all build pages dev create

all: build

dev:
	hugo server -D

build:
	git submodule update --init --recursive
	hugo

# Same command Cloudflare Pages runs for production and preview builds.
pages:
	./scripts/pages-build.sh

create:
	hugo new posts/$(slug)/index.md
