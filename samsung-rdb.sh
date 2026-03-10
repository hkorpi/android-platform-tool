#!/usr/bin/env bash

docker run --rm --net=host \
  --cap-drop ALL \
  --security-opt no-new-privileges \
  android-platform-tools ./rdb