#!/bin/bash

export SYSTEM_NAME=LinuxArm64
export TRIPLET_NAME=arm64-unknown-linux-gnueabi
export BUILD_TYPE=rel

export INSTALL_BASE=/home/cloud/work/workspace/vaapi
export INSTALL_PREFIX=${INSTALL_BASE}/${SYSTEM_NAME}/${TRIPLET_NAME}

export CLANG_VERSION=v20_clang-13.0.1-centos7
export CLANG_DIR=/home/cloud/work/tools/clang/${CLANG_VERSION}
export TARGET_CPU_ARCH=aarch64-unknown-linux-gnueabi
export SYSROOT=${CLANG_DIR}/${TARGET_CPU_ARCH}
export CC=${SYSROOT}/bin/clang
export CXX=${SYSROOT}/bin/clang++

export UE_THIRD_PARTY_SOURCE_DIR=/home/cloud/work/workspace/Unreal/UnrealEngines/UE_5_1/Engine/Source/ThirdParty
export UE_LIBCXX_INCLUDE_DIR=${UE_THIRD_PARTY_SOURCE_DIR}/Unix/LibCxx/include
export UE_LIBCXX_LIBRARY_DIR=${UE_THIRD_PARTY_SOURCE_DIR}/Unix/LibCxx/lib/Unix/${TARGET_CPU_ARCH}

export CFLAGS="-I${INSTALL_PREFIX}/include -I${INSTALL_PREFIX}/share/xtrans/include -Wno-unused-command-line-argument -fPIC -DPIC -fms-extensions -mno-outline-atomics"
export CXXFLAGS="${CFLAGS} -I${UE_LIBCXX_INCLUDE_DIR} -I${UE_LIBCXX_INCLUDE_DIR}/c++/v1 -stdlib=libc++ -nostdinc++"
export LDFLAGS="-Bsymbolic-functions -stdlib=libc++ -L${INSTALL_PREFIX}/lib -L${UE_LIBCXX_LIBRARY_DIR} ${UE_LIBCXX_LIBRARY_DIR}/libc++.a ${UE_LIBCXX_LIBRARY_DIR}/libc++abi.a"
export LIBS="${UE_LIBCXX_LIBRARY_DIR}/libc++.a ${UE_LIBCXX_LIBRARY_DIR}/libc++abi.a -ldl -lm -lc -lgcc_s -lgcc -pthread"

cd ../../buildtrees/
mkdir -p libx11/${TRIPLET_NAME}-${BUILD_TYPE}/
cd -

cd ../../buildtrees/libx11/${TRIPLET_NAME}-${BUILD_TYPE}/

make clean
make distclean

ln -sf ${SYSROOT}/bin/ld.lld /usr/bin/ld

#./../src/6f6284c7fa-370239cc24.clean/configure --host=${TARGET_CPU_ARCH} --enable-malloc0returnsnull=yes --disable-silent-rules --verbose --enable-shared --disable-static --prefix=${INSTALL_PREFIX}

./../src/6f6284c7fa-370239cc24.clean/configure --host=aarch64-unknown-linux-gnueabi --enable-malloc0returnsnull=yes --disable-silent-rules --verbose --enable-shared --disable-static --prefix=/home/cloud/work/workspace/vaapi/LinuxArm64/arm64-unknown-linux-gnueabi '--bindir=${prefix}/tools/libx11/bin' '--sbindir=${prefix}/tools/libx11/sbin' '--libdir=${prefix}/lib' '--mandir=${prefix}/share/libx11' '--docdir=${prefix}/share/libx11' '--datarootdir=${prefix}/share/libx11'

/usr/bin/make V=1 -j 17 -f Makefile all
make install

ln -sf /usr/bin/x86_64-linux-gnu-ld /usr/bin/ld

cd -
