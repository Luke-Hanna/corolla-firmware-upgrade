# Car-side bridge firmware (ESP-IDF 6.1.1 with bridge/patches applied: the patch lets the
# AVRCP target answer the head unit's track info queries).
cmake_minimum_required(VERSION 3.16)
set(EXTRA_COMPONENT_DIRS ../common)
include($ENV{IDF_PATH}/tools/cmake/project.cmake)
project(bridge-car)
