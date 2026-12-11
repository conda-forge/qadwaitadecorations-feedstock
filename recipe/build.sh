#!/bin/bash
set -ex

if [[ "${CONDA_BUILD_CROSS_COMPILATION:-0}" == "1" ]]; then
    # Let the target Qt find its host tools (moc, ...) in $BUILD_PREFIX
    CMAKE_ARGS="${CMAKE_ARGS} -DQT_HOST_PATH=${BUILD_PREFIX}"
fi

cmake -GNinja -B build -S . ${CMAKE_ARGS} \
    -DUSE_QT6=ON \
    -DCMAKE_INSTALL_PREFIX=$PREFIX \
    -DQT_PLUGINS_DIR=$PREFIX/lib/qt6/plugins

cmake --build build --parallel
cmake --install build
