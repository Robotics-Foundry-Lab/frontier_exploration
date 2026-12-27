source /opt/ros/humble/setup.bash
source /workspace/install/setup.bash

ros2 run explore_lite explore --ros-args --params-file "$(dirname "${BASH_SOURCE[0]}")/config/explore.yaml" -p use_sim_time:="${USE_SIM_TIME:-false}"