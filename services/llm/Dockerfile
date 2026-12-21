FROM ghcr.io/mostlygeek/llama-swap:unified-cuda

RUN curl -fsSL https://raw.githubusercontent.com/RustingStudio/RustingStrata/main/install.sh \
    | RUSTINGSTRATA_DIR=/usr/local/bin sh

RUN rustingstrata --version
