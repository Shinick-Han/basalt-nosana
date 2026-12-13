# Basalt (https://github.com/jesdga95/basalt) packaged for Nosana: the official v0.7.3 Linux x64
# release archive on a CUDA runtime base, plus the hf CLI so the job can fetch its model at start.
# The base matches the CUDA the release was built with (13.0.2), so the host only needs a 580.95+ driver.
ARG CUDA_TAG=13.0.2
FROM nvidia/cuda:${CUDA_TAG}-runtime-ubuntu24.04

ARG BASALT_VERSION=v0.7.3
ARG BASALT_SHA256=800395a6520157e02096d9397548e8da0f492077e13b4c8fbc409659132852a3

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates curl python3 python3-venv libavcodec60 libavformat60 libavutil58 libswscale7 \
    && rm -rf /var/lib/apt/lists/*

# bin/basalt serve uses the .venv at the install root when it is there.
RUN curl -fsSL -o /tmp/basalt.tgz \
        "https://github.com/jesdga95/basalt/releases/download/${BASALT_VERSION}/basalt-${BASALT_VERSION}-linux-x64.tar.gz" \
    && echo "${BASALT_SHA256}  /tmp/basalt.tgz" | sha256sum -c - \
    && tar -xzf /tmp/basalt.tgz -C /opt \
    && mv "/opt/basalt-${BASALT_VERSION}-linux-x64" /opt/basalt \
    && rm /tmp/basalt.tgz \
    && python3 -m venv /opt/basalt/.venv \
    && /opt/basalt/.venv/bin/pip install --no-cache-dir -r /opt/basalt/requirements.txt "huggingface_hub[hf_xet]==2.7.0"

COPY --chmod=755 entrypoint.sh /usr/local/bin/basalt-nosana

ENV HOME=/data \
    PYTHONUNBUFFERED=1 \
    PATH=/opt/basalt/bin:/opt/basalt/.venv/bin:$PATH

EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/basalt-nosana"]
