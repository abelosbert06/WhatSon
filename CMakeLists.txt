cmake_minimum_required(VERSION 3.16)
project(WhatSon VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick WebSockets Sql)
find_package(Protobuf REQUIRED)

qt_standard_project_setup(REQUIRES 6.8)

protobuf_generate_cpp(PROTO_SRCS PROTO_HDRS proto/message.proto)

qt_add_executable(appWhatSon
    src/main.cpp                 # Path updated
    ${PROTO_SRCS}
    ${PROTO_HDRS}
)

qt_add_qml_module(appWhatSon
    URI WhatSon.App
    VERSION 1.0
    QML_FILES
        src/ui/Main.qml
        SOURCES src/include/IMessageService.h
)

target_include_directories(appWhatSon PRIVATE include)

target_link_libraries(appWhatSon PRIVATE
    Qt6::Quick
    Qt6::WebSockets
    Qt6::Sql
    protobuf::libprotobuf
)
