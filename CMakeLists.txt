cmake_minimum_required(VERSION 3.15)
project(ComputerNetwork C)

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)

add_executable(ComputerNetwork src/main.c src/greet.c)
target_include_directories(ComputerNetwork PRIVATE include third_party)

add_executable(memory-user src/memory-user.c)
