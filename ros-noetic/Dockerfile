# 基於 base image
FROM jetson-base:jp5.1.2

# 加入 ROS1 apt source + 安裝 ROS + 工具
RUN apt-get update && apt-get install -y \
    software-properties-common \
    && sh -c 'echo "deb http://packages.ros.org/ros/ubuntu \
    $(lsb_release -sc) main" > /etc/apt/sources.list.d/ros1.list' \
    && curl -s https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | apt-key add - \
    && apt-get update && apt-get install -y \
        ros-noetic-desktop-full \
        python3-rosdep \
        python3-rosinstall \
        python3-rosinstall-generator \
        python3-wstool \
        python3-catkin-tools \
    && rm -rf /var/lib/apt/lists/*

# 初始化 rosdep
RUN rosdep init || true
RUN rosdep update

# ROS 環境變數
SHELL ["/bin/bash", "-c"]
RUN echo "source /opt/ros/noetic/setup.bash" >> /etc/bash.bashrc
# 每次開啟 container 時通常是非 login shell，.bashrc 不一定會被執行，因此直接修改 /etc/bash.bashrc

WORKDIR /workspace