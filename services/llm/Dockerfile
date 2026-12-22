FROM ghcr.io/mostlygeek/llama-swap:unified-cuda

# RustingStrata
RUN curl -fsSL https://raw.githubusercontent.com/RustingStudio/RustingStrata/main/install.sh \
    | RUSTINGSTRATA_DIR=/usr/local/bin sh

# Native Strata
RUN curl -fsSL --connect-timeout 15 --max-time 120 \
    https://github.com/Niko1221/Strata/releases/latest/download/install.sh \
    -o /tmp/strata-install.sh \
    && sh /tmp/strata-install.sh \
    && rm /tmp/strata-install.sh

ENV PATH="/root/.local/bin:${PATH}"

RUN rustingstrata --version && strata --version
