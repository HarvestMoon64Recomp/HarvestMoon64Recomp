include(ExternalProject)
set(HOST_TOOLS_DIR "${CMAKE_BINARY_DIR}/host-tools")
ExternalProject_Add(recomp_host_tools
    SOURCE_DIR "${CMAKE_CURRENT_LIST_DIR}/host-tools"
    BINARY_DIR "${HOST_TOOLS_DIR}"
    CMAKE_GENERATOR "Unix Makefiles"
    CMAKE_ARGS
        "-DCMAKE_BUILD_TYPE=Release"
        "-DCMAKE_OSX_SYSROOT=macosx"
        # Xcode exports IPHONEOS_DEPLOYMENT_TARGET to its script phases.
        # An explicit macOS deployment target overrides that environment.
        "-DCMAKE_OSX_DEPLOYMENT_TARGET=11.0"
        "-DCMAKE_OSX_ARCHITECTURES=${CMAKE_HOST_SYSTEM_PROCESSOR}"
        "-DRT64_SOURCE_DIR=${CMAKE_SOURCE_DIR}/lib/rt64"
    BUILD_ALWAYS TRUE
    BUILD_BYPRODUCTS "${HOST_TOOLS_DIR}/file_to_c" "${HOST_TOOLS_DIR}/spirv_cross_msl"
    INSTALL_COMMAND ""
)
foreach(tool file_to_c spirv_cross_msl)
    add_executable(${tool} IMPORTED GLOBAL)
    set_target_properties(${tool} PROPERTIES IMPORTED_LOCATION "${HOST_TOOLS_DIR}/${tool}")
    add_dependencies(${tool} recomp_host_tools)
endforeach()
