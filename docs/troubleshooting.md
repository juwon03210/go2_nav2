# 안 될 때

| 증상 | 원인과 해결 |
|---|---|
| `Invalid frame ID "odom"` | `odom → base_link` TF가 없습니다. odometry 노드를 확인하세요. |
| `Invalid frame ID "map"` | 초기 위치를 지정하지 않았습니다. RViz에서 2D Pose Estimate를 지정하세요. |
| 지도가 보이지 않음 | `./run.sh map`이 켜져 있는지 확인하세요. |
| 목표를 보내도 움직이지 않음 | `ros2 topic echo /cmd_vel`을 확인하세요. 값이 나오면 로봇 쪽 연결 문제입니다. |
| `/cmd_vel`이 0이거나 나오지 않음 | `/scan_stable`이 끊기지 않는지 확인하세요. |
| Behavior Tree 파일을 찾지 못함 | `ros2 launch`를 직접 쓰면 생깁니다. `./run.sh nav`를 사용하세요. |
| `extrapolation into the future` 반복 | 센서와 PC의 시각이 다르거나 시간 설정이 맞지 않습니다. 실제 로봇에서는 `--sim` 없이 실행하세요. |
| 위치가 두 곳을 오가며 튐 | EKF와 다른 odometry가 같은 TF를 내보내고 있습니다. [설명](setup.md#ekf는-꼭-필요한가) |
| 빌드 중 `No module named 'em'` | venv나 conda가 켜진 상태로 빌드했습니다. `build`, `install`, `log` 폴더를 지우고 `./install.sh`를 실행하세요. |
