
mkdir build
cd build

# Configure step
cmake ${CMAKE_ARGS} ..             \
    -GNinja                        \
    -DCMAKE_BUILD_TYPE=Release     \
    -DCMAKE_PREFIX_PATH=$PREFIX    \
    -DCMAKE_INSTALL_PREFIX=$PREFIX \
    -DXSQL_BUILD_XSQLITE_EXECUTABLE=OFF \
    -DCMAKE_FIND_DEBUG_MODE=OFF \
    -DXEUS_LITE_USE_SHARED_XEUS=OFF \
    -DCMAKE_C_FLAGS="-sSHARED_MEMORY=1 -sWASMFS"  \
    -DCMAKE_CXX_FLAGS="-sSHARED_MEMORY=1 -sWASMFS" \
    -DCMAKE_EXE_LINKER_FLAGS="-sWASMFS -sSHARED_MEMORY=1 -g"

# Build step
ninja install
