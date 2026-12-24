function(smash64_fetch_zlib)
    include(FetchContent)
    set(CMAKE_POLICY_DEFAULT_CMP0077 NEW)
    set(ZLIB_BUILD_SHARED OFF)
    set(ZLIB_BUILD_STATIC ON)
    set(ZLIB_BUILD_TESTING OFF)
    set(ZLIB_INSTALL OFF)

    FetchContent_Declare(smash64_zlib
        URL https://github.com/madler/zlib/releases/download/v1.3.2/zlib-1.3.2.tar.gz
            https://zlib.net/fossils/zlib-1.3.2.tar.gz
        URL_HASH SHA256=bb329a0a2cd0274d05519d61c667c062e06990d72e125ee2dfa8de64f0119d16
    )
    FetchContent_MakeAvailable(smash64_zlib)

    FetchContent_Declare(smash64_gzip
        URL https://codeload.github.com/mapbox/gzip-hpp/tar.gz/7546b35aba5917154a0e9ae43f804b57d22bb966
        URL_HASH SHA256=0bba9e5e9d0212c9534981ce776c7489dc7538666fecdbcfb9b1fb2e80e3a242
        SOURCE_SUBDIR header-only
    )
    FetchContent_MakeAvailable(smash64_gzip)
    add_library(smash64_gzip INTERFACE)
    target_include_directories(smash64_gzip SYSTEM INTERFACE "${smash64_gzip_SOURCE_DIR}/include")
    target_link_libraries(smash64_gzip INTERFACE ZLIB::ZLIBSTATIC)
endfunction()

smash64_fetch_zlib()
