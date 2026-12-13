cmake_minimum_required(VERSION 3.10)
project(CalculatorProject CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Статична бібліотека
add_library(calculator STATIC src/calculator.cpp)
target_include_directories(calculator PUBLIC src)

# Виконуваний файл
add_executable(calc_app src/main.cpp)
target_link_libraries(calc_app PRIVATE calculator)
