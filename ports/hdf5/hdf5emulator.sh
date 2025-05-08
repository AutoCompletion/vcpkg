#!/bin/bash

mkdir -p /home/cloud/work/tools/vcpkg/vcpkg/buildtrees/hdf5/arm64-unknown-linux-gnueabi-rel/bin/
cp -pPf /home/cloud/work/tools/vcpkg/vcpkg/buildtrees/hdf5/x64-unknown-linux-gnu-rel/bin/H5* /home/cloud/work/tools/vcpkg/vcpkg/buildtrees/hdf5/arm64-unknown-linux-gnueabi-rel/bin/
"$@"
