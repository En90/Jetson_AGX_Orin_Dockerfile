JP_VER = jp5.1.2

build-base:
	docker build -t jetson-base:$(JP_VER) base/

build-ros1:
	docker build -t jetson-ros-noetic:$(JP_VER) ros-noetic/

build-ros2:
	docker build -t jetson-ros2-foxy:$(JP_VER) ros2-foxy/

build-all: build-base build-ros1 build-ros2