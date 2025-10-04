
mkdir build
cd build




# Configure step
cmake ${CMAKE_ARGS} ..              \
    -GNinja                         \
    -DCMAKE_BUILD_TYPE=Release      \
    -DCMAKE_PREFIX_PATH=$PREFIX     \
    -DCMAKE_INSTALL_PREFIX=$PREFIX  \
    -Dpybind11_DIR=$PREFIX/lib/python3.13/site-packages/pybind11/share/cmake/pybind11 \
    -D_PYBIND11_CROSSCOMPILING=ON \
    -DCMAKE_C_FLAGS="-sSHARED_MEMORY=1 -sWASMFS"  \
    -DCMAKE_CXX_FLAGS="-sSHARED_MEMORY=1 -sWASMFS" \
    -DCMAKE_EXE_LINKER_FLAGS="-sWASMFS -sSHARED_MEMORY=1 -g" \

# Build step
ninja install
