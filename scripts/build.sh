#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later

# Builds ikernel for Android arm64 into build/android.
set -e
cd "$(dirname "$0")/.."
NDK="${ANDROID_NDK:-$HOME/Android/Sdk/ndk/$(ls "$HOME/Android/Sdk/ndk" | sort -V | tail -1)}"
cmake -S . -B build/android -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_TOOLCHAIN_FILE="$NDK/build/cmake/android.toolchain.cmake" \
  -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-33 >/dev/null
cmake --build build/android
