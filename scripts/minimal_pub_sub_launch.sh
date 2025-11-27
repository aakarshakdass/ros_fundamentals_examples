#!/bin/bash

cleanup() {
  echo "Cleaning up ROS 2 processes..."
  ros2 daemon stop
  kill 0
  exit
}

trap 'cleanup' SIGINT

# Start publisher in background
ros2 run ros2_fundamentals_examples py_minimal_publisher.py &
PUBLISHER_PID=$!

sleep 1

# Start subscriber in background
ros2 run ros2_fundamentals_examples py_minimal_subscriber.py &
SUBSCRIBER_PID=$!

# Wait for both
wait $PUBLISHER_PID
wait $SUBSCRIBER_PID
