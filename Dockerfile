# syntax=docker/dockerfile:1

FROM debian:bookworm-slim AS builder

ARG BRACKEN_VERSION=v2.9

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        git \
        g++ \
        make \
        python3 \
        perl \
        bash \
    && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 --branch "${BRACKEN_VERSION}" https://github.com/jenniferlu717/Bracken.git /src

WORKDIR /src
RUN bash install_bracken.sh \
    && test -x /src/bracken \
    && test -x /src/bracken-build \
    && test -x /src/src/kmer2read_distr

FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        bash \
        perl \
        python3 \
        python-is-python3 \
        libstdc++6 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /src /opt/bracken

RUN ln -s /opt/bracken/bracken /usr/local/bin/bracken \
    && ln -s /opt/bracken/bracken-build /usr/local/bin/bracken-build \
    && ln -s /opt/bracken/src/kmer2read_distr /usr/local/bin/kmer2read_distr

WORKDIR /data
CMD ["bracken", "-h"]
