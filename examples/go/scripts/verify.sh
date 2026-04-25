#!/usr/bin/env bash
set -euo pipefail

echo "[verify] fmt check"
test -z "$(gofmt -l .)"

echo "[verify] vet"
go vet ./...

echo "[verify] test"
go test ./...

echo "[verify] build"
go build ./...