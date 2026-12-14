#!/usr/bin/env bash

# https://zmk.dev/docs/development/local-toolchain/build-flash

set -eu

cd /work/.west-workspace

# Settings reset
west build -s zmk/app -d /work/build/settings_reset -b nice_nano//zmk \
  --pristine \
  -- \
  -DSHIELD="settings_reset" \
  -DZMK_CONFIG=/work/config

# /work/build/settings_reset/zephyr/zmk.uf2

# Left half
west build -s zmk/app -d /work/build/left -b nice_nano//zmk -S studio-rpc-usb-uart \
  --pristine \
  -- \
  -DSHIELD="corne_left nice_view_adapter nice_view" \
  -DZMK_CONFIG=/work/config \
  -DZMK_EXTRA_MODULES=/work

# /work/build/left/zephyr/zmk.uf2

# Right half
west build -s zmk/app -d /work/build/right -b nice_nano//zmk \
  --pristine \
  -- \
  -DSHIELD="corne_right nice_view_adapter nice_view" \
  -DZMK_CONFIG=/work/config \
  -DZMK_EXTRA_MODULES=/work

# /work/build/right/zephyr/zmk.uf2
