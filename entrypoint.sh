#!/bin/bash
set -e

echo 'export ROS_DISTRO="humble"' >> ~/.bashrc
echo 'export ROS_DOMAIN_ID=0' >> ~/.bashrc
echo 'export RMW_IMPLEMENTATION="rmw_cyclonedds_cpp"' >> ~/.bashrc
echo 'export CYCLONEDDS_URI=file:///workspace/cyclonedds.xml' >> ~/.bashrc

exec "$@"
