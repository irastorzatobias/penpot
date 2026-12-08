#!/usr/bin/env bash
# PERSONAL FORK: builds the backend jar in a Clojure container and the local image
# `penpot-personal/backend:2.18.7` the install at ~/Desktop/penpot runs.
set -euo pipefail
cd "$(dirname "$0")/../.."
docker run --rm -v "$PWD":/src -v penpot-fork-m2:/root/.m2 -v penpot-fork-gitlibs:/root/.gitlibs \
  -w /src/backend clojure:temurin-21-tools-deps-bookworm \
  sh -c 'mkdir -p target/classes && echo 2.18.7-personal > target/classes/version.txt && cp ../CHANGES.md target/classes/changelog.md && clojure -T:build jar'
docker build -f docker/personal/Dockerfile.backend -t penpot-personal/backend:2.18.7 .
