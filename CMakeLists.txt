cmake_minimum_required(VERSION 3.16)

project(qmltermapp VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Widgets)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appqmltermapp
    main.cpp
)

qt_add_qml_module(appqmltermapp
    URI qmltermapp
    VERSION 1.0
    QML_FILES Main.qml
        qml/RotateableVirtualKeyboard.qml

)

set_target_properties(appqmltermapp PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

# Define a cache variable with a default of 90
set(DEFAULT_ROTATION 0 CACHE STRING "Default screen rotation")

# Pass this value to the C++ code as a preprocessor definition
target_compile_definitions(appqmltermapp PRIVATE APP_ROTATION=${DEFAULT_ROTATION})

target_link_libraries(appqmltermapp
    PRIVATE Qt6::Quick
    PRIVATE Qt6::Widgets
)

include(GNUInstallDirs)
install(TARGETS appqmltermapp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
