# go2_nav2

Unitree Go2용 **Nav2 설정과 launch 파일**을 모은 ROS 2 패키지입니다.

> [anemoiiaa/go2_nav2](https://github.com/anemoiiaa/go2_nav2)의 fork이며, 설정과 launch 파일은 원본 저장소에서 작성된 것입니다.

## 구성

| 경로 | 내용 |
|---|---|
| `launch/slam.launch.py` | Nav2 서버와 AMCL 실행. 이름과 달리 SLAM 노드는 포함하지 않음 |
| `launch/ekf.launch.py` | `robot_localization` EKF 실행 |
| `params/nav2_params.yaml` | AMCL, MPPI 컨트롤러, 코스트맵, 플래너, 충돌 모니터 설정 |
| `params/behavior_tree/` | 경로 스무딩과 재계획을 포함한 Behavior Tree |
| `config/ekf_local.yaml` | EKF 설정 (IMU 입력) |
| `map/` | 예제 2D 지도 |

## 주요 설정

| 항목 | 값 |
|---|---|
| 컨트롤러 | MPPI, `DiffDrive`, 최대 1.20 m/s, 2.6 rad/s |
| 전역 플래너 | Navfn (A*) |
| AMCL 모델 | `OmniMotionModel` |
| 프레임 | `map` → `odom` → `base_link` |
| 스캔 입력 | `/scan_stable` (AMCL, 로컬 코스트맵), `/scan_fast` (전역 코스트맵 클리어링) |

## 빌드

Nav2와 `robot_localization`이 필요합니다.

```bash
mkdir -p ~/nav_ws/src && cd ~/nav_ws/src
git clone https://github.com/juwon03210/go2_nav2.git
cd ..
colcon build --symlink-install --packages-select go2_nav2
source install/setup.bash
```

## 실행

`/map`, `/scan_stable`, `/scan_fast`, `odom → base_link` TF가 준비되어 있어야 합니다. 지도 서버는 launch에 포함되어 있지 않으므로 따로 실행합니다.

```bash
ros2 launch go2_nav2 ekf.launch.py
ros2 launch go2_nav2 slam.launch.py use_sim_time:=false
```

## 실행 전 확인

- `params/nav2_params.yaml`의 Behavior Tree 경로가 `/home/robit/bt/...`로 고정되어 있습니다. 내 환경의 경로로 바꾸세요.
- 기본값이 시뮬레이션 시간(`use_sim_time: true`)입니다. 실제 로봇에서는 launch 인자와 함께 YAML의 값도 확인하세요.
- 최대 속도가 빠르게 설정되어 있습니다. 실제 로봇에서는 낮은 값부터 시험하세요.
- 원본 저장소에 대상 ROS 2 배포판과 라이선스가 명시되어 있지 않습니다.
