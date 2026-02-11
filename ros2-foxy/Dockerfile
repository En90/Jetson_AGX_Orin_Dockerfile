FROM jetson-base:jp5.1.2

# 安裝必要工具 + 加入 ROS2 apt source + 安裝 ROS2
RUN apt-get update && apt-get install -y \
    software-properties-common \
    curl \
    gnupg \
    lsb-release \
    && curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | apt-key add - \
    && echo "deb http://packages.ros.org/ros2/ubuntu \
        $(lsb_release -cs) main" > /etc/apt/sources.list.d/ros2.list \
    && apt-get update && apt-get install -y \
        ros-foxy-desktop \
        python3-colcon-common-extensions \
        python3-argcomplete \
    && rm -rf /var/lib/apt/lists/*

# 設定 ROS2 環境
SHELL ["/bin/bash", "-c"]
RUN echo "source /opt/ros/foxy/setup.bash" >> /etc/bash.bashrc

WORKDIR /workspace