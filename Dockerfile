FROM rust:1.83-slim AS builder
WORKDIR /src
COPY Cargo.toml Cargo.lock ./
RUN mkdir src && echo "fn main() {}" > src/main.rs && cargo build --release && rm -rf src
COPY src ./src
RUN touch src/main.rs && cargo build --release

FROM debian:bookworm-slim
WORKDIR /app
RUN useradd -u 1001 -m nonroot
COPY --from=builder /src/target/release/neg-rust-buildpack /app/app
EXPOSE 8080
USER nonroot
CMD ["/app/app"]