#!/usr/bin/env bash
# 필요한 것을 확인하고 이 패키지를 빌드한다. 다시 실행해도 된다.
#   ./install.sh
# sudo 명령은 직접 실행하지 않는다. 빠진 패키지가 있으면 설치 명령을 보여 주고 멈춘다.
set -eo pipefail
cd "$(dirname "$(readlink -f "$0")")"

stop() { printf '\n[중단] %s\n' "$1" >&2; exit 1; }
[ $# -eq 0 ] || { echo "이 스크립트에는 옵션이 없습니다: ./install.sh" >&2; exit 2; }

echo "[1/3] ROS 2 Humble"
[ -f /opt/ros/humble/setup.bash ] || stop "ROS 2 Humble이 없습니다: https://docs.ros.org/en/humble/Installation.html"
# ROS는 시스템 Python으로 빌드해야 한다. 켜져 있는 venv나 conda는 이 스크립트 안에서만 무시한다
unset VIRTUAL_ENV CONDA_PREFIX
export PATH="/usr/bin:$PATH"
source /opt/ros/humble/setup.bash

echo "[2/3] 필요한 패키지"
missing=()
command -v colcon >/dev/null || missing+=(python3-colcon-common-extensions)
for package in nav2_amcl nav2_behaviors nav2_bringup nav2_bt_navigator nav2_collision_monitor nav2_controller \
               nav2_lifecycle_manager nav2_map_server nav2_mppi_controller nav2_navfn_planner nav2_planner \
               nav2_smoother nav2_util nav2_velocity_smoother nav2_waypoint_follower \
               rclcpp_components robot_localization rviz2; do
    ros2 pkg prefix "$package" >/dev/null 2>&1 || missing+=("ros-humble-${package//_/-}")
done
[ ${#missing[@]} -eq 0 ] || stop "빠진 패키지가 있습니다. 먼저 실행하세요:
  sudo apt install ${missing[*]}"

echo "[3/3] 빌드"
colcon build --symlink-install --base-paths . || stop "빌드에 실패했습니다. 위의 오류를 확인하세요."
printf '\n빌드가 끝났습니다. 사용법: ./run.sh\n'
