# Pinned stable base image via specific digest for deterministic builds
FROM ubuntu:22.04@sha256:607e961ae8ee4fc234c1f868ed18f328f47e62d4957e84ca3b7a2bb373be143c

# Install standard core dependencies needed by typical environments
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    python3-pip \
    jq \
    && rm -rf /var/lib/apt/lists/*

# Install specific testing framework dependencies required for the verifier harness
RUN pip3 install --no-cache-dir pytest pytest-ctrf

# Establish isolated evaluation user permissions 
RUN useradd -m -s /bin/bash agent
WORKDIR /workspace

# Copy testing artifacts and data sources securely
COPY access.log /workspace/access.log
RUN chown -R agent:agent /workspace

# Create standard mounting points for logging persistence
RUN mkdir -p /logs/agent /logs/verifier /output && chmod -R 777 /logs /output
