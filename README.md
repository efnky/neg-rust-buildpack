# neg-rust-buildpack

Minimal Rust web service (using the lightweight `tiny_http` framework) with
**no Dockerfile**. The objective is that the deploy process — whose buildpacks
do **not** support Rust — falls back to **suggesting that you add a Dockerfile**.

## Files
- `Cargo.toml` — Rust manifest (depends on `tiny_http`)
- `src/main.rs` — HTTP server, responds `Hello, world!`, listens on `$PORT` (default 8080)
- (no `Dockerfile` — intentionally absent)

## Run locally
```bash
cargo run
# then open http://localhost:8080
```

## Test objective
- There is a valid Rust manifest (`Cargo.toml`), so language detection = Rust.
- Build method selection: no `Dockerfile` is present, so the deployer would try
  a buildpack — but Rust is **not covered** by the standard buildpacks.
- Expected outcome: the deploy should **suggest adding a Dockerfile** (the
  recommended path for unsupported-language builds), rather than silently
  failing detection.

## Fix the deploy
Add a Dockerfile, e.g.:
```dockerfile
FROM rust:1.79 AS build
WORKDIR /app
COPY . .
RUN cargo build --release

FROM debian:bookworm-slim
COPY --from=build /app/target/release/neg-rust-buildpack /usr/local/bin/app
CMD ["app"]
```
