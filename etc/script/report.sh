#!/usr/bin/env bash

set -euo pipefail
echo "" > cover.out
echo "test pkg"
go test -count=1 -failfast -timeout 120s ./pkg/... -coverprofile cover.out -covermode=atomic


cd components
echo "" > cover.out
echo "test components"
go test -count=1 -failfast -timeout 120s ./... -coverprofile cover.out -covermode=atomic
tail -n +2 cover.out >> ../cover.out
cd ..

echo "overall coverage:"
go tool cover -func=cover.out | tail -n 1
