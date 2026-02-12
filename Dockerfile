FROM osrf/ros:humble-desktop

SHELL ["/bin/bash", "-c"]

RUN apt-get update && apt-get install -y \
    git curl vim \
    python3-pip \
    python3-colcon-common-extensions \
    python3-rosdep \
    iputils-ping \
    net-tools \
    netcat-openbsd \
    libgl1 libgl1-mesa-dri libegl1 mesa-utils \
    libglib2.0-0 \

    ros-humble-ros2-control \
    ros-humble-ros2-controllers \
    ros-humble-controller-manager \
    ros-humble-hardware-interface \
    ros-humble-joint-state-broadcaster \
    ros-humble-joint-trajectory-controller \

    && rm -rf /var/lib/apt/lists/*

# --- rosdep setup ---
RUN apt-get update && apt-get install -y \
    rosdep init || true && rosdep update

WORKDIR /root/ws

COPY docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

RUN echo 'source /opt/ros/humble/setup.bash' >> /root/.bashrc && \
    echo 'if [ -f /root/ws/install/setup.bash ]; then source /root/ws/install/setup.bash; fi' >> /root/.bashrc

CMD ["/bin/bash"]