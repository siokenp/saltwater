#!/bin/sh
set -ev
#cargo fmt --all -- --check
cargo clippy --all --all-features -- -D clippy::correctness -D unused-imports -W clippy::all
cargo test --all --all-features
