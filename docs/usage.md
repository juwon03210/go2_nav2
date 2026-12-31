# 사용법

> [!WARNING]
> `/cmd_vel`이 로봇에 연결되어 있으면 목표를 보내는 순간 움직입니다. 최대 속도가 1.20 m/s로 빠르므로 처음에는 [속도를 낮추고](tuning.md) 시험하세요.

먼저 [연결 준비](setup.md)의 토픽과 TF가 나오는지 확인합니다. 명령마다 터미널을 하나씩 사용합니다.

1. 지도를 켭니다. 생략하면 예제 지도를 사용합니다.
   ```bash
   ./run.sh map ~/maps/my_map.yaml
   ```
2. Nav2를 켭니다. `go`를 입력해야 시작합니다.
   ```bash
   ./run.sh nav
   ```
3. RViz를 켭니다.
   ```bash
   ./run.sh rviz
   ```
4. RViz의 **2D Pose Estimate**로 현재 위치를 지정합니다. 지정하기 전에는 `map` 프레임이 없다는 메시지가 나오는 것이 정상입니다.
5. 스캔이 지도와 겹치는지 확인하고 목표를 보냅니다.

시뮬레이션에서는 `./run.sh nav --sim`을 사용합니다. `/clock`이 필요하며, 확인 없이 바로 시작합니다.

## `run.sh nav`가 하는 일

원본 `params/nav2_params.yaml`에는 Behavior Tree 경로가 `/home/robit/bt/...`로 고정되어 있고 시뮬레이션 시간이 켜져 있습니다. `run.sh`는 원본을 고치지 않고, 이 두 가지만 맞춘 복사본 `build/nav2_params.yaml`을 만들어 사용합니다.

복사본은 실행할 때마다 새로 만들어지므로 **설정은 원본에서 바꾸세요.** `ros2 launch`를 직접 쓴다면 경로와 시간 설정도 직접 고쳐야 합니다.
