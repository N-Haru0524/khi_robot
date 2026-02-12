#!/bin/bash
set -e

# 1. ROS本体をsource
source /opt/ros/humble/setup.bash

cd /root/ws

# 2. src が存在すれば依存解決（初回のみ実行される）
if [ -d "src" ]; then
    rosdep update || true
    rosdep install --from-paths src --ignore-src -r -y || true
fi

# 3. install が無ければビルド
if [ ! -f "install/setup.bash" ]; then
    echo "Building workspace..."
    colcon build --symlink-install
fi

# 4. workspaceをsource
if [ -f "install/setup.bash" ]; then
    source install/setup.bash
fi

exec "$@"
      