set_target_properties(HarvestMoon64Recompiled PROPERTIES
    MACOSX_BUNDLE TRUE
    MACOSX_BUNDLE_GUI_IDENTIFIER "io.github.harvestmoon64recomp.harvestmoon64recomp"
    MACOSX_BUNDLE_BUNDLE_NAME "Harvest Moon 64: Recompiled"
    MACOSX_BUNDLE_BUNDLE_VERSION "1"
    MACOSX_BUNDLE_SHORT_VERSION_STRING "1.2.3"
    MACOSX_BUNDLE_INFO_PLIST "${CMAKE_CURRENT_LIST_DIR}/Info.plist.in"
    XCODE_ATTRIBUTE_TARGETED_DEVICE_FAMILY "1,2"
    XCODE_ATTRIBUTE_PRODUCT_BUNDLE_IDENTIFIER "io.github.harvestmoon64recomp.harvestmoon64recomp"
    XCODE_ATTRIBUTE_ASSETCATALOG_COMPILER_APPICON_NAME AppIcon
)

set(IOS_ICON_CATALOG "${CMAKE_SOURCE_DIR}/icons/ios/Assets.xcassets")
set_source_files_properties("${IOS_ICON_CATALOG}" PROPERTIES MACOSX_PACKAGE_LOCATION Resources)
target_sources(HarvestMoon64Recompiled PRIVATE "${IOS_ICON_CATALOG}")

file(GLOB_RECURSE IOS_ASSETS CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/assets/*")
foreach(asset IN LISTS IOS_ASSETS)
    file(RELATIVE_PATH relative "${CMAKE_SOURCE_DIR}" "${asset}")
    if (NOT relative MATCHES "^assets/scss/")
        get_filename_component(directory "${relative}" DIRECTORY)
        set_source_files_properties("${asset}" PROPERTIES MACOSX_PACKAGE_LOCATION "Resources/${directory}")
        target_sources(HarvestMoon64Recompiled PRIVATE "${asset}")
    endif()
endforeach()
set_source_files_properties("${CMAKE_SOURCE_DIR}/recompcontrollerdb.txt" PROPERTIES MACOSX_PACKAGE_LOCATION Resources)
target_sources(HarvestMoon64Recompiled PRIVATE "${CMAKE_SOURCE_DIR}/recompcontrollerdb.txt")
set_source_files_properties("${RECOMP_IOS_CA_BUNDLE}" PROPERTIES MACOSX_PACKAGE_LOCATION Resources)
target_sources(HarvestMoon64Recompiled PRIVATE "${RECOMP_IOS_CA_BUNDLE}")
