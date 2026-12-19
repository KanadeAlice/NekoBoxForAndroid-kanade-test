#!/usr/bin/env bash

source "buildScript/init/env.sh"
export CGO_ENABLED=1
export GO386=softfloat

cd libcore
# TEST BRANCH ONLY - must not reach main: resolving dependencies at build time makes the build
# unreproducible. 1.15 reshapes the graph (new module paths, quic-go v0.66, sing-ffi) far past what
# mirroring go.sum by hand can get right, and this machine has no Go toolchain to tidy with.
go mod tidy || exit 1
rel=1 ./build.sh || exit 1
