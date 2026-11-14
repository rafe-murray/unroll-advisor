# Ithemal prediction image: upstream docker/Dockerfile minus MySQL, Qt and Jupyter.
# Build context is Ithemal's docker/ directory (for its pinned conda env list).
# x86-only (DynamoRIO, linux-64 conda pins), so on the M2 it runs under emulation.
FROM debian:stretch

# stretch has moved to the Debian archive.
RUN printf 'deb http://archive.debian.org/debian stretch main\ndeb http://archive.debian.org/debian-security stretch/updates main\n' > /etc/apt/sources.list && \
    apt-get -o Acquire::Check-Valid-Until=false update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y -qq build-essential cmake curl wget ca-certificates

RUN wget --quiet -O /tmp/install_conda.sh https://repo.anaconda.com/miniconda/Miniconda2-4.6.14-Linux-x86_64.sh && \
    sh /tmp/install_conda.sh -b -p /opt/conda && rm /tmp/install_conda.sh
COPY env /tmp/docker_env
# The pinned pytorch-1.1.0 conda package is gone from the pytorch channel (404), so take the
# same release as PyTorch's CPU wheel instead; cudatoolkit is dropped since inference is CPU-only.
ARG TORCH_WHL=https://download.pytorch.org/whl/cpu/torch-1.1.0-cp27-cp27mu-linux_x86_64.whl
ARG TORCH_SHA256=f53243bda918601a394b1e87a5cf5645a51cf8dc6005e1a96f66b9e0d0a7a2b2
RUN grep -vE '/(pytorch|cudatoolkit)-' /tmp/docker_env > /tmp/env && \
    /opt/conda/bin/conda create -q --name ithemal --file /tmp/env && /opt/conda/bin/conda clean -qay && \
    wget --quiet -O /tmp/torch-1.1.0-cp27-cp27mu-linux_x86_64.whl $TORCH_WHL && \
    echo "$TORCH_SHA256  /tmp/torch-1.1.0-cp27-cp27mu-linux_x86_64.whl" | sha256sum -c - && \
    /opt/conda/envs/ithemal/bin/pip install -q --no-deps /tmp/torch-1.1.0-cp27-cp27mu-linux_x86_64.whl && \
    rm /tmp/torch-*.whl

RUN curl -sL https://github.com/DynamoRIO/dynamorio/releases/download/release_7_0_0_rc1/DynamoRIO-Linux-7.0.0-RC1.tar.gz | tar xz -C /opt
ENV DYNAMORIO_HOME=/opt/DynamoRIO-Linux-7.0.0-RC1 \
    ITHEMAL_HOME=/ithemal \
    MPLBACKEND=Agg \
    PYTHONPATH=/ithemal/learning/pytorch:/ithemal/common \
    PATH=/opt/conda/envs/ithemal/bin:/opt/conda/bin:$PATH

# Tokenizer only (the dynamic/static DynamoRIO clients are for data collection).
COPY --from=src / /ithemal
RUN mkdir -p /ithemal/data_collection/build && cd /ithemal/data_collection/build && \
    cmake -DDynamoRIO_DIR=$DYNAMORIO_HOME/cmake -DCMAKE_BUILD_TYPE=Release .. >/dev/null && \
    make tokenizer

WORKDIR /ithemal
