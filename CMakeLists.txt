cmake_minimum_required(VERSION 3.16)

project(HMi_car VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)
set (CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appHMi_car
    main.cpp
)

qt_add_qml_module(appHMi_car
    URI HMi_car
    QML_FILES
        Main.qml




    QML_FILES Backgroud_image.qml
    RESOURCES Resource.qrc
    QML_FILES Rectangle18.qml
    QML_FILES Topnavigation.qml
    QML_FILES Navicons.qml
    QML_FILES Map.qml
    QML_FILES CarMovement.qml
    QML_FILES Destination.qml
    QML_FILES Directions.qml
    QML_FILES TimeDate.qml
    QML_FILES CenterImage.qml
    QML_FILES WeatherDisplay.qml

)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appHMi_car PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appHMi_car
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appHMi_car
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appHMi_car
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
