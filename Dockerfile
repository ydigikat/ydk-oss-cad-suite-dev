# -------------------------------------------------------------------
# Builds a docker container for building projects using the Gowin
# EDA toolset and RISC-V cross compiler.
# -------------------------------------------------------------------

# Ubuntu core (22.04 LTS is specified by Gowin)
FROM ubuntu:22.04

# Environment
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# Release Package URLs - change these if you need different versions etc.
ARG VERIBLE_PKG=https://github.com/chipsalliance/verible/releases/download/v0.0-4128-gce6d8b4b/verible-v0.0-4128-gce6d8b4b-linux-static-x86_64.tar.gz
ARG RISCV_PKG=https://github.com/xpack-dev-tools/riscv-none-elf-gcc-xpack/releases/download/v14.2.0-3/xpack-riscv-none-elf-gcc-14.2.0-3-linux-x64.tar.gz
ARG OSS_CAD=https://github.com/YosysHQ/oss-cad-suite-build/releases/download/2026-11-24/oss-cad-suite-linux-x64-20261124.tgz


# -------------------------------------------------------------------
# Install software dependencies
# -------------------------------------------------------------------
RUN apt-get update
    
# Tools and library dependencies.  
RUN apt-get install -y --no-install-recommends ca-certificates \
    build-essential make git zip wget 

# -------------------------------------------------------------------
# Verible.
# -------------------------------------------------------------------
RUN wget ${VERIBLE_PKG} -nv -O verible.tar.gz && \
    tar -xvzf verible.tar.gz && chmod +x  verible*/* && cp verible*/bin/* /usr/local/bin && rm verible.tar.gz

# -------------------------------------------------------------------
# GCC RISC-V cross compiler
# -------------------------------------------------------------------
RUN wget -q  ${RISCV_PKG} -nv -O riscv.tar.gz && \
    tar -xzf riscv.tar.gz -C /opt && mv /opt/xpack-riscv* /opt/riscv-none-elf && rm riscv.tar.gz



# -------------------------------------------------------------------
# OSS-CAD Suite
# -------------------------------------------------------------------
RUN wget ${OSS_CAD} -nv -O oss_cad.tgz && \
    tar -xvzf oss_cad.tgz -C /opt

# -------------------------------------------------------------------
# CMake 
# -------------------------------------------------------------------
ARG CMAKE_PKG=https://github.com/Kitware/CMake/releases/download/v4.4.2/cmake-4.4.2-linux-x86_64.sh
RUN wget ${CMAKE_PKG} -nv -O cmake.sh && \
    chmod +x cmake.sh && ./cmake.sh --skip-license --prefix=/usr/local --exclude-subdir && rm cmake.sh

# -------------------------------------------------------------------
# Python
# -------------------------------------------------------------------
RUN apt-get install -y python3 python-is-python3

# -------------------------------------------------------------------
# slang plugin for OSS-CAD Suite
# ------------------------------------------------------------------    
ENV PATH="/opt/oss-cad-suite/bin:${PATH}"
ARG SLANG_PLUGIN=https://github.com/povik/yosys-slang
RUN git clone --recursive ${SLANG_PLUGIN}
RUN cd yosys-slang && \
    cmake -B build . && \
    make -C build -j$(nproc)
RUN cd yosys-slang && cp build/slang.so /opt/oss-cad-suite/share/yosys/plugins
RUN ls /opt/oss-cad-suite/share/yosys/plugins


# Clean up
RUN rm -rf /var/lib/apt/lists/*