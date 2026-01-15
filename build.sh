#!/usr/bin/env bash

set -e

# --- 1. Check parameter -------------------------------------------------------
if [ -z "$1" ]; then
	echo "Usage: $0 <executable_name>"
	exit 1
fi

EXEC_NAME="$1"

# --- 2. Create CMakeLists.txt -------------------------------------------------
cat >CMakeLists.txt <<EOF
cmake_minimum_required(VERSION 3.10)

project(${EXEC_NAME} CXX)

set(CMAKE_CXX_STANDARD 98)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

file(GLOB_RECURSE SOURCES "srcs/*.cpp")

add_executable(${EXEC_NAME} \${SOURCES})

target_include_directories(${EXEC_NAME} PRIVATE incs)

target_compile_options(${EXEC_NAME} PRIVATE
    -g3 -O0 -Werror -Wall -Wextra
)
EOF

echo "Created CMakeLists.txt"

# --- 3. Create folders --------------------------------------------------------
mkdir -p srcs incs build
echo "Created srcs/, incs/, and build/ directories"

# --- 4. Create default main.cpp if missing -----------------------------------
if [ ! -f srcs/main.cpp ]; then
	cat >srcs/main.cpp <<EOF
#include <iostream>

int main() {
    std::cout << "Hello from ${EXEC_NAME}!" << std::endl;
    return 0;
}
EOF
	echo "Created srcs/main.cpp"
else
	echo "srcs/main.cpp already exists, skipping"
fi

# --- 5. Run CMake -------------------------------------------------------------
cd build
cmake ..
make -j"$(getconf _NPROCESSORS_ONLN)"
cd ..

# --- 6. Symlink compile_commands.json ----------------------------------------
ln -sf build/compile_commands.json .

echo "Project initialized successfully!"
