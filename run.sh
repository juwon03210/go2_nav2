#!/usr/bin/env bash
# 자주 쓰는 실행 명령을 모았다. 인자 없이 실행하면 사용법이 나온다.
set -eo pipefail
here="$(dirname "$(readlink -f "$0")")"

usage() {
    cat <<'TXT'
사용법: ./run.sh <명령>

  map [지도.yaml]    지도 서버 실행 (생략하면 map/map.yaml)
  nav [--sim]       AMCL + Nav2 실행. 로봇이 움직일 수 있어 go를 입력해야 시작
                    --sim: 시뮬레이션 시간 사용, 확인 없이 시작
  ekf               IMU용 EKF 실행
  rviz              Nav2 기본 화면으로 RViz 실행

필요한 토픽과 TF, 자세한 설명: docs/
TXT
}
fail() { echo "$1" >&2; exit "${2:-1}"; }

command="${1:-help}"
[ $# -eq 0 ] || shift
case "$command" in
    map) [ $# -le 1 ] || fail "사용법: ./run.sh map [지도.yaml]" 2 ;;
    nav) [ $# -eq 0 ] || { [ $# -eq 1 ] && [ "$1" = --sim ]; } || fail "사용법: ./run.sh nav [--sim]" 2 ;;
    ekf|rviz) [ $# -eq 0 ] || fail "사용법: ./run.sh $command" 2 ;;
    help|-h|--help) usage; exit 0 ;;
    *) echo "모르는 명령: $command" >&2; usage >&2; exit 2 ;;
esac

[ -f "$here/install/setup.bash" ] || fail "아직 빌드되지 않았습니다. 먼저 실행하세요: $here/install.sh"
export PATH="/usr/bin:$PATH"
source /opt/ros/humble/setup.bash
source "$here/install/local_setup.bash"

case "$command" in
    map)
        map="${1:-$here/map/map.yaml}"
        [ -f "$map" ] || fail "지도 파일이 없습니다: $map"
        map="$(readlink -f "$map")"
        # map_server는 lifecycle 노드라 켠 뒤 활성화해야 지도를 발행한다
        ros2 run nav2_util lifecycle_bringup map_server &
        exec ros2 run nav2_map_server map_server --ros-args -p "yaml_filename:=$map" ;;
    nav)
        sim=false
        [ $# -eq 0 ] || sim=true
        # 원본 설정은 그대로 두고, Behavior Tree 경로와 시간 설정만 맞춘 복사본을 쓴다
        params="$here/build/nav2_params.yaml"
        sed -e "s|/home/robit/bt/|$here/params/behavior_tree/|" \
            -e "s|use_sim_time: true|use_sim_time: $sim|" "$here/params/nav2_params.yaml" > "$params"
        if [ "$sim" = false ]; then
            printf '[주의] /cmd_vel이 로봇에 연결되어 있으면 목표를 보내는 순간 움직입니다 (최대 1.20 m/s).\n주변을 비우고 리모컨 정지를 준비하세요.\n'
            read -r -p "시작하려면 go를 입력하세요: " answer || true
            [ "$answer" = go ] || fail "취소했습니다."
        fi
        exec ros2 launch go2_nav2 slam.launch.py "use_sim_time:=$sim" "params_file:=$params" ;;
    ekf)  exec ros2 launch go2_nav2 ekf.launch.py ;;
    rviz) exec ros2 run rviz2 rviz2 -d "$(ros2 pkg prefix --share nav2_bringup)/rviz/nav2_default_view.rviz" ;;
esac
