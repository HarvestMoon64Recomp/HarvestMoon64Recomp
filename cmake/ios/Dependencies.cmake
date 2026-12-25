# Build device libraries with the ios SDKs.
include(FetchContent)

function(recomp_fetch_ios_dependencies)
    set(CMAKE_POLICY_DEFAULT_CMP0077 NEW)
    set(CMAKE_POLICY_DEFAULT_CMP0126 NEW)
    set(BUILD_SHARED_LIBS OFF)
    set(CMAKE_SKIP_INSTALL_RULES ON)

    set(SDL_SHARED OFF)
    set(SDL_STATIC ON)
    set(SDL_TEST OFF)
    set(SDL_TESTS OFF)
    FetchContent_Declare(sdl2
        URL https://github.com/libsdl-org/SDL/releases/download/release-2.32.10/SDL2-2.32.10.tar.gz
        URL_HASH SHA256=5f5993c530f084535c65a6879e9b26ad441169b3e25d789d83287040a9ca5165
    )
    FetchContent_MakeAvailable(sdl2)

    set(FT_DISABLE_ZLIB ON)
    set(FT_DISABLE_BZIP2 ON)
    set(FT_DISABLE_PNG ON)
    set(FT_DISABLE_HARFBUZZ ON)
    set(FT_DISABLE_BROTLI ON)
    FetchContent_Declare(freetype
        URL https://download.savannah.gnu.org/releases/freetype/freetype-2.14.3.tar.xz
        URL_HASH SHA256=36bc4f1cc413335368ee656c42afca65c5a3987e8768cc28cf11ba775e785a5f
    )
    FetchContent_MakeAvailable(freetype)
    add_library(Freetype::Freetype ALIAS freetype)

    set(ENABLE_PROGRAMS OFF)
    set(ENABLE_TESTING OFF)
    set(MBEDTLS_FATAL_WARNINGS OFF)
    set(USE_STATIC_MBEDTLS_LIBRARY ON)
    set(USE_SHARED_MBEDTLS_LIBRARY OFF)
    FetchContent_Declare(mbedtls
        URL https://github.com/Mbed-TLS/mbedtls/releases/download/mbedtls-3.6.8/mbedtls-3.6.8.tar.bz2
        URL_HASH SHA256=bc54b818e87f49c0b3281dd85d24adaede0e63b4e822e3fbd49c005a38b9595b
    )
    FetchContent_MakeAvailable(mbedtls)

    set(MBEDTLS_INCLUDE_DIR "${mbedtls_SOURCE_DIR}/include")
    set(MBEDTLS_LIBRARY mbedtls)
    set(MBEDX509_LIBRARY mbedx509)
    set(MBEDCRYPTO_LIBRARY mbedcrypto)

    set(HAVE_MBEDTLS_DES_CRYPT_ECB OFF)
    set(CURL_DISABLE_NTLM ON)
    set(CURL_USE_MBEDTLS ON)
    set(CURL_USE_OPENSSL OFF)
    set(CURL_USE_PKGCONFIG OFF)
    set(BUILD_STATIC_LIBS ON)
    set(BUILD_CURL_EXE OFF)
    set(BUILD_TESTING OFF)
    set(BUILD_EXAMPLES OFF)
    set(BUILD_LIBCURL_DOCS OFF)
    set(BUILD_MISC_DOCS OFF)
    set(ENABLE_CURL_MANUAL OFF)
    set(CURL_DISABLE_INSTALL ON)
    set(CURL_ENABLE_EXPORT_TARGET OFF)
    set(HTTP_ONLY ON)
    set(CURL_ZLIB OFF)
    set(CURL_BROTLI OFF)
    set(CURL_ZSTD OFF)
    set(CURL_USE_LIBPSL OFF)
    set(CURL_USE_LIBSSH2 OFF)
    set(USE_LIBIDN2 OFF)
    set(USE_NGHTTP2 OFF)
    set(CURL_CA_BUNDLE none CACHE STRING "CA bundle is supplied at runtime" FORCE)
    set(CURL_CA_PATH none CACHE STRING "Do not use a host CA directory" FORCE)
    FetchContent_Declare(ios_curl
        URL https://curl.se/download/curl-8.22.0.tar.xz
        URL_HASH SHA256=f7ef3ae8a22e521f289803fe93543eb64c329b58aa73a9e224dfd915a2a5f4f7
    )
    FetchContent_MakeAvailable(ios_curl)
endfunction()

set(CMAKE_DISABLE_FIND_PACKAGE_PkgConfig TRUE)
recomp_fetch_ios_dependencies()
set(CMAKE_DISABLE_FIND_PACKAGE_Freetype TRUE) # RmlUi uses the target above.

set(RECOMP_IOS_CA_BUNDLE "${CMAKE_BINARY_DIR}/cacert.pem")
file(DOWNLOAD https://curl.se/ca/cacert-2026-12-03.pem "${RECOMP_IOS_CA_BUNDLE}"
    TLS_VERIFY ON
    EXPECTED_HASH SHA512=a7c464e7423c9ed32781b3b9b8e3da0d6241509c4dfa4f3a669758a53c83777a818ef6125d15adf19e1e196b274e6e5fcb97df58ee848173c376eb2f87ccfe13
)
