vcpkg_from_sourceforge(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO libdc1394/libdc1394-2
    REF "${VERSION}"
    FILENAME "libdc1394-${VERSION}.tar.gz"
    SHA512 aace8ef46d06a23c3ae45edd26b30a9cb0eb714523707ed80795e7bf32dc1334ce47c1ea5362d524188fd99796c9bdbe2d2439028053b85d3acf0c3edebb1130
    PATCHES
        fix-macosx.patch
)

vcpkg_configure_make(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        "--disable-examples"
        ac_cv_lib_raw1394_raw1394_channel_modify=no
        ac_cv_path_SDL_CONFIG=no
)
vcpkg_install_make()

file(APPEND "${CURRENT_PACKAGES_DIR}/lib/pkgconfig/libdc1394-2.pc" "\nRequires.private: libusb-1.0\n")
if(NOT VCPKG_BUILD_TYPE)
    file(APPEND "${CURRENT_PACKAGES_DIR}/debug/lib/pkgconfig/libdc1394-2.pc" "\nRequires.private: libusb-1.0\n")
endif()
vcpkg_fixup_pkgconfig()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share")

file(INSTALL "${SOURCE_PATH}/COPYING" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)
