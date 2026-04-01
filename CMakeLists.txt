cmake_minimum_required(VERSION 3.16)

project(rough_ui VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(apprough_ui
    main.cpp
)

qt_add_qml_module(apprough_ui
    URI rough_ui
    QML_FILES
        Main.qml
        QML_FILES Page2.qml
        SOURCES
        SOURCES InventoryManager.h
        SOURCES InventoryManager.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(apprough_ui PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.apprough_ui
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(apprough_ui
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS apprough_ui
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
