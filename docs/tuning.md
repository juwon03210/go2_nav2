# 자주 바꾸는 설정

모두 `params/nav2_params.yaml`에 있습니다. 바꾼 뒤 `./run.sh nav`를 다시 실행하면 적용됩니다.

## 속도

아래 두 곳을 **함께** 바꿉니다.

| 위치 | 항목 | 현재 값 |
|---|---|---|
| `controller_server` → `FollowPath` | `vx_max`, `vx_min`, `wz_max` | 1.20, -0.50 m/s, 2.6 rad/s |
| `velocity_smoother` | `max_velocity`, `min_velocity` | `[1.20, 0.0, 2.60]`, `[-0.50, 0.0, -2.60]` |

실제 로봇에서는 전진 0.3 m/s, 회전 0.5 rad/s 정도의 낮은 값부터 시험하는 것을 권장합니다.

## 장애물과의 거리

| 항목 | 현재 값 | 설명 |
|---|---|---|
| `footprint` | 0.50 × 0.30 m | 로봇 크기. **실제 Go2 크기와 장착물에 맞게 확인 필요** |
| `inflation_radius` | 0.3 m | 장애물 주변 여유. 크게 하면 멀리 돌아감 |
| `CostCritic` → `cost_weight` | 3.2 | 크게 하면 장애물을 더 피함 |
| `collision_monitor` → `time_before_collision` | 1.2 s | 충돌이 예상될 때 감속을 시작하는 시점 |

## 도착 판정

| 항목 | 현재 값 |
|---|---|
| `xy_goal_tolerance` | 0.25 m |
| `yaw_goal_tolerance` | 0.25 rad |

## 연산량

제어가 밀리면 `FollowPath`의 `batch_size`(1600)나 `iteration_count`(2)를 줄여 보세요.
