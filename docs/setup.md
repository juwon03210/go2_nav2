# 연결 준비

이 패키지에는 **설정과 launch 파일만** 있습니다. 센서, odometry, 로봇 제어 노드는 따로 준비해 아래 이름에 맞춰 연결합니다.

## 입력

| 이름 | 종류 | 용도 |
|---|---|---|
| `/map` | `OccupancyGrid` | 2D 지도. `./run.sh map`이 발행 |
| `/scan_stable` | `LaserScan` | AMCL, 로컬 코스트맵, 충돌 모니터 |
| `/scan_fast` | `LaserScan` | 전역 코스트맵에서 지나간 장애물 지우기. `velodyne` 프레임 기준 |
| `/odom` | `Odometry` | 현재 속도와 위치 |
| `odom → base_link` | TF | 로봇의 이동량 |
| `base_link → 센서 프레임` | TF | LiDAR 장착 위치 |

스캔 토픽이 `/scan` 하나뿐이라면 `params/nav2_params.yaml`에서 토픽 이름을 바꾸세요.

## 출력

| 이름 | 종류 | 설명 |
|---|---|---|
| `/cmd_vel` | `Twist` | 충돌 모니터를 거친 최종 속도 |
| `map → odom` | TF | AMCL의 위치 추정 결과 |

`/cmd_vel`을 Go2의 이동 명령으로 바꾸는 노드는 포함되어 있지 않습니다.

## EKF는 꼭 필요한가

`config/ekf_local.yaml`은 `/imu/data`의 roll, pitch와 각속도만 사용합니다. **x, y 이동량 입력이 없어 이 설정만으로는 로봇의 이동을 추정할 수 없습니다.**

- LiDAR odometry처럼 `odom → base_link`를 이미 내보내는 노드가 있다면 EKF를 켜지 마세요. 같은 TF를 두 곳에서 내보내면 위치가 튑니다.
- EKF를 쓰려면 이동량이 담긴 odometry를 `odom0` 입력으로 추가하세요.
