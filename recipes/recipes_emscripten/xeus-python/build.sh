mkdir build
cd build

# remove all the fake pythons
rm -f $PREFIX/bin/python*


export CMAKE_PREFIX_PATH=$PREFIX
export CMAKE_SYSTEM_PREFIX_PATH=$PREFIX

if [[ $target_platform == "emscripten-wasm32" ]]; then
    export USE_WASM=ON
#    export PYTHON=$BUILD_PREFIX/bin/python
    rm -rf $BUILD_PREFIX/include/python3.13
    ln -s $PREFIX/include/python3.13 $BUILD_PREFIX/include/python3.13
    # get the current port for squashfs support , this should probably got to a separate build
    git clone https://github.com/martenrichter/emscripten_wasm_squashfs.git
    # Configure step
    cmake ${CMAKE_ARGS} ..                                \
        -GNinja                                           \
        -DCMAKE_BUILD_TYPE=Release                        \
        -DCMAKE_PREFIX_PATH=$PREFIX                       \
        -DCMAKE_INSTALL_PREFIX=$PREFIX                    \
        -DXPYT_EMSCRIPTEN_WASM_BUILD=$USE_WASM  \
        -Dpybind11_DIR=$PREFIX/lib/python3.13/site-packages/pybind11/share/cmake/pybind11 \
        -D_PYBIND11_CROSSCOMPILING=ON \
        -DCMAKE_C_FLAGS="-sSHARED_MEMORY=1  -sWASMFS"  \
        -DCMAKE_CXX_FLAGS="-sSHARED_MEMORY=1  -sWASMFS" \
        -DCMAKE_EXE_LINKER_FLAGS="-L$PREFIX/lib -sWASMFS -s EXPORTED_FUNCTIONS=['_wasmfs_create_squashfs_backend_memfile','_malloc','_free'] \
        --use-port=emscripten_wasm_squashfs/ports/libsquashfs.py:compressions=zstd:nolibdeps=true:includedir=$PREFIX/include \
        --use-port=emscripten_wasm_squashfs/ports/emscripten_wasm_squashfs.py \
        -sWASMFS -sSHARED_MEMORY=1  -g"
else 
    export USE_WASM=OFF
     # Configure step
    cmake ${CMAKE_ARGS} ..                                \
        -GNinja                                           \
        -DCMAKE_BUILD_TYPE=Release                        \
        -DCMAKE_PREFIX_PATH=$PREFIX                       \
        -DCMAKE_INSTALL_PREFIX=$PREFIX                    \
        -DXPYT_EMSCRIPTEN_WASM_BUILD=$USE_WASM
fi

# Build step
ninja

ninja install

# remove raw-kernel
rm -rf $PREFIX/share/jupyter/kernels/xpython-raw/

