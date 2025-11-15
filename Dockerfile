FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && \
    apt install -y --no-install-recommends \
    build-essential \
    cmake \
    ninja-build \
    wget \
    ca-certificates \
    libgl1-mesa-dev \
    libx11-dev \
    libasound-dev \
    libxrandr-dev \
    libxinerama-dev \
    libxcursor-dev \
    libxi-dev \
    git \
    vim \
    # ------------------------------------ \
    # PAKIETY DLA CROSS-COMPILATION WINDOW \
    g++-mingw-w64-x86-64 \
    mingw-w64-x86-64-dev \
     # ------------------------------------ \
    && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /usr/src/app

CMD ["/bin/bash"]
