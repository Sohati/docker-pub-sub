FROM osrf/ros:humble-desktop

RUN apt-get update && apt-get install -y \
    python3-pip \
    python3-colcon-common-extensions \
    ros-humble-rmw-cyclonedds-cpp \
    ros-humble-demo-nodes-py \
    ros-humble-rqt \
    ros-humble-rqt-common-plugins \
 && rm -rf /var/lib/apt/lists/*

ENV RMW_IMPLEMENTATION=rmw_cyclonedds_cpp

SHELL ["/bin/bash","-lc"]
RUN echo "source /opt/ros/humble/setup.bash" >> /root/.bashrc

WORKDIR /app
CMD ["bash","-lc","bash"]
