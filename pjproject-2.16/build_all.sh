#!/bin/sh
export ANDROID_NDK_ROOT=/home/siwangqishiq/android_ndk/android-ndk-r28c/
export JAVA_HOME=/usr/bin

ROOT_DIR=$(pwd)

build_one() {
    ABI=$1
    echo "===== build $ABI ====="

    cd "$ROOT_DIR"
    make distclean

    TARGET_ABI=$ABI \
    CFLAGS="-D__BIONIC_NO_PAGE_SIZE_MACRO" \
    LDFLAGS="-Wl,-z,max-page-size=16384" \
    ./configure-android

    make dep
    make clean
    make

    cd pjsip-apps/src/swig
    make clean
    make
}

build_one arm64-v8a
build_one armeabi-v7a
build_one x86_64
build_one x86
