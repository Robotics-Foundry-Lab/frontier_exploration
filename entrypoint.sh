source /opt/ros/humble/setup.bash
source /workspace/install/setup.bash

ros2 run explore_lite explore --ros-args --params-file /workspace/src/m-explore-ros2/explore/config/params.yaml -p use_sim_time:="${USE_SIM_TIME:-false}"