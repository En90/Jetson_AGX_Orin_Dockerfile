# 選擇 L4T base 版本 對應 JetPack 5.1.2
FROM nvcr.io/nvidia/l4t-jetpack:r35.4.1 

# 基本套件
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    curl \
    wget \
    python3-pip \
    python3-setuptools \
    locales \
    && rm -rf /var/lib/apt/lists/*

# 設定 locale（ROS 常見）
RUN locale-gen en_US.UTF-8
ENV LANG en_US.UTF-8
ENV LC_ALL en_US.UTF-8

# 預設工作目錄
WORKDIR /workspace
