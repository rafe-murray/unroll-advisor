cmake_minimum_required(VERSION 3.20)
project(UnrollAdvisor LANGUAGES C CXX)

# Point at the LLVM install with -DLLVM_DIR=<prefix>/lib/cmake/llvm.
find_package(LLVM REQUIRED CONFIG)
message(STATUS "Using LLVM ${LLVM_PACKAGE_VERSION} from ${LLVM_DIR}")

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(UnrollAdvisor MODULE UnrollAdvisor.cpp)
set_target_properties(UnrollAdvisor PROPERTIES PREFIX "" SUFFIX ".so")
target_include_directories(UnrollAdvisor SYSTEM PRIVATE ${LLVM_INCLUDE_DIRS})
separate_arguments(LLVM_DEFS NATIVE_COMMAND "${LLVM_DEFINITIONS}")
target_compile_definitions(UnrollAdvisor PRIVATE ${LLVM_DEFS})
if(NOT LLVM_ENABLE_RTTI)
  target_compile_options(UnrollAdvisor PRIVATE -fno-rtti)
endif()

# By default LLVM symbols resolve against the host tool (opt) at load time.
# If opt is statically linked without exported symbols, link libLLVM instead.
option(UA_LINK_LLVM_DYLIB "Link the plugin against libLLVM" OFF)
if(UA_LINK_LLVM_DYLIB)
  target_link_libraries(UnrollAdvisor PRIVATE LLVM)
elseif(APPLE)
  target_link_options(UnrollAdvisor PRIVATE -undefined dynamic_lookup)
endif()
