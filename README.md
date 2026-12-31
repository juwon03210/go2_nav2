# go2_nav2

![ROS 2 Humble](https://img.shields.io/badge/ROS_2-Humble-22314E?logo=ros&logoColor=white)
![Ubuntu 22.04](https://img.shields.io/badge/Ubuntu-22.04-E95420?logo=ubuntu&logoColor=white)
![Python 3](https://img.shields.io/badge/Python-3-3776AB?logo=python&logoColor=white)

Unitree Go2용 **Nav2 설정과 launch 파일**을 모은 ROS 2 패키지입니다.

> [anemoiiaa/go2_nav2](https://github.com/anemoiiaa/go2_nav2)의 fork이며, 설정과 launch 파일은 원본 저장소에서 작성된 것입니다. 이 fork에서는 설치·실행 스크립트와 문서를 추가했습니다.

## 구성

| 경로 | 내용 |
|---|---|
| `launch/slam.launch.py` | Nav2 서버와 AMCL 실행. 이름과 달리 SLAM 노드는 포함하지 않음 |
| `launch/ekf.launch.py` | `robot_localization` EKF 실행 |
| `params/nav2_params.yaml` | AMCL, MPPI 컨트롤러, 코스트맵, 플래너, 충돌 모니터 설정 |
| `params/behavior_tree/` | 경로 스무딩과 재계획을 포함한 Behavior Tree |
| `config/ekf_local.yaml` | EKF 설정 (IMU 입력) |
| `map/` | 예제 2D 지도 |
| `install.sh`, `run.sh`, `docs/` | 설치, 실행 명령 모음, 사용 설명서 |

## 주요 설정

| 항목 | 값 |
|---|---|
| 컨트롤러 | MPPI, `DiffDrive`, 최대 1.20 m/s, 2.6 rad/s |
| 전역 플래너 | Navfn (A*) |
| AMCL 모델 | `OmniMotionModel` |
| 프레임 | `map` → `odom` → `base_link` |
| 스캔 입력 | `/scan_stable` (AMCL, 로컬 코스트맵), `/scan_fast` (전역 코스트맵 클리어링) |

## 동작 구조

```mermaid
flowchart LR
    MAP["/map"] --> AMCL
    SCAN["/scan_stable"] --> AMCL
    AMCL -->|TF map → odom| PLAN[Navfn 플래너]
    PLAN --> MPPI[MPPI 컨트롤러]
    SCAN --> MPPI
    MPPI --> VS[속도 스무더] --> CM[충돌 모니터] -->|/cmd_vel| ROBOT((로봇))
```

## 설치

```bash
git clone https://github.com/juwon03210/go2_nav2.git
cd go2_nav2
./install.sh
```

`install.sh`는 빠진 패키지가 있으면 설치 명령을 알려 주고 멈춥니다.

## 사용법

센서, odometry, 로봇 제어 노드는 포함되어 있지 않습니다. 먼저 [연결 준비](docs/setup.md)를 확인하세요.

| 명령 | 하는 일 |
|---|---|
| `./run.sh map [지도.yaml]` | 지도 서버 실행 |
| `./run.sh nav [--sim]` | AMCL과 Nav2 실행 ⚠️ |
| `./run.sh rviz` | RViz 실행 |
| `./run.sh ekf` | IMU용 EKF 실행 (선택) |

⚠️ `/cmd_vel`이 로봇에 연결되어 있으면 목표를 보내는 순간 움직입니다. `--sim`이 없으면 `go`를 입력해야 시작합니다.

## 문서

- [연결 준비](docs/setup.md)
- [사용법](docs/usage.md)
- [자주 바꾸는 설정](docs/tuning.md)
- [안 될 때](docs/troubleshooting.md)

## 라이선스

원본 저장소에 라이선스가 명시되어 있지 않습니다. 사용하거나 재배포하기 전에 원본 작성자에게 확인하세요.
