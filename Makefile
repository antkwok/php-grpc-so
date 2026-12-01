include .env.developer

version := $(shell git describe --tags --exact-match HEAD 2>/dev/null)

gen_changelog:
	@echo "generate changelog"
	git-chglog --sort semver > CHANGELOG.md

md2pdf:
	@echo "md 2 pdf"
	md-to-pdf CHANGELOG.md

build_prod:
	@test -n "$(version)" || { echo "HEAD is not a git tag. Example: git tag v1.0.0 && git push origin v1.0.0"; exit 1; }
	@echo "Build production docker image for $(version)"
	docker build -f Dockerfile -t antkwok/php-grpc-so:latest -t antkwok/php-grpc-so:$(version) .

build_prod_m1:
	@test -n "$(version)" || { echo "HEAD is not a git tag. Example: git tag v1.0.0 && git push origin v1.0.0"; exit 1; }
	@echo "Build production docker image for $(version)"
	docker buildx build --platform=linux/amd64 -f Dockerfile  -t antkwok/php-grpc-so:latest -t antkwok/php-grpc-so:$(version) .

push_prod:
	@test -n "$(version)" || { echo "HEAD is not a git tag. Example: git tag v1.0.0 && git push origin v1.0.0"; exit 1; }
	@echo "Push image for $(version)"
	docker login --username=$(DOCKER_LOGIN_USERNAME) && \
	docker push antkwok/php-grpc-so:$(version)

push_prod_latest:
	@echo "Push image for latest"
	docker login --username=$(DOCKER_LOGIN_USERNAME) && \
	docker push antkwok/php-grpc-so:latest
