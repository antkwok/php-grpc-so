# php-grpc-so

## For Docker Development Environment
```bash

# for build and recreate
docker-compose up --build --force-recreate --no-deps -d

# for down, it will destroy all container, but the volume still exist
docker-compose down
```

## For Docker Production Image build and push
```bash
# 1. docker build Production
docker build -f Dockerfile -t grpc-image .

# 2. Log on to an instance of Container Registry Enterprise Edition
docker login --username=[your username]

# 3. Push image to the registry
docker login --username=[your username]
docker tag [ImageId] antkwok/php-grpc-so:[tag]
docker push antkwok/php-grpc-so:[tag]
```

## GitHub Actions (linux/amd64 → Docker Hub)

`.github/workflows/docker-publish.yml` runs only when you push a git tag. It builds `Dockerfile` for `linux/amd64` and pushes:

- `antkwok/php-grpc-so:<git tag>`
- `antkwok/php-grpc-so:latest`

The image version is the tag name.

### Release

```bash
git tag v1.0.0
git push origin v1.0.0
```

That push starts the workflow. Pushing a branch does not.

### One-time setup

1. In Docker Hub, open Account Settings → Personal access tokens → Generate. Set access to Read & Write, then copy the token. It is shown only once. Do not use your account password, and do not commit the token.
2. In this GitHub repo, open Settings → Secrets and variables → Actions → New repository secret. Add both:
   - `DOCKERHUB_USERNAME` = `antkwok`
   - `DOCKERHUB_TOKEN` = the token from step 1
3. Push a tag, as above. The run shows up under the Actions tab as **Build and push amd64 image**.
