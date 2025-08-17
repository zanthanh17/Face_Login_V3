# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\pbl5_facelogin_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\pbl5_facelogin_autogen.dir\\ParseCache.txt"
  "pbl5_facelogin_autogen"
  )
endif()
