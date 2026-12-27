#!/bin/bash
set -e

vcs import < src/ros2.repos src
# Our changes to explore_lite. Can be run again: a patch that is already in there is skipped
for patch in "$PWD"/patches/*.patch; do
    if git -C src/m-explore-ros2 apply --reverse --check "$patch" 2>/dev/null; then
        echo "$(basename "$patch") is already applied"
    else
        git -C src/m-explore-ros2 apply "$patch"
        echo "$(basename "$patch") applied"
    fi
done
sudo apt-get update
rosdep update --rosdistro=$ROS_DISTRO
rosdep install --from-paths src --ignore-src -y --rosdistro=$ROS_DISTRO
