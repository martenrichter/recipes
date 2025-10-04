echo "DIR" $(pwd)

mkdir -p build
cd build

export CMAKE_PREFIX_PATH=$PREFIX 
export CMAKE_SYSTEM_PREFIX_PATH=$PREFIX 

echo "CXX" $CXX
echo "CC" $CC

export CC=emcc
export CXX=em++


# cp $BUILD_PREFIX/share/gnuconfig/config.* .

# Configure step
emmake cmake ${CMAKE_ARGS} ..  \
    -DCMAKE_BUILD_TYPE=Release      \
    -DCMAKE_PREFIX_PATH=$PREFIX     \
    -DCMAKE_INSTALL_PREFIX=$PREFIX  \
    -DBUILD_RUNTIME_BROWSER=ON \
    -DBUILD_RUNTIME_NODE=OFF \
    -DLINK_LIBMPDEC=OFF \
    -DLINK_LIBEXPAT=OFF \
    -DLINK_LIBLZMA=ON \
    -DWITH_NODE_TESTS=OFF \
    -Dpybind11_DIR=$PREFIX/lib/python3.13/site-packages/pybind11/share/cmake/pybind11 \
    -D_PYBIND11_CROSSCOMPILING=ON \
    -Dpyjs_runtime_browser_LINK_OPTIONS="-lembind -Wno-unused-command-line-argument \"SHELL: -s MODULARIZE=1\" \"SHELL: -s EXPORT_NAME=\\\"createModule\\\"\" \"SHELL: -s EXPORT_ES6=0\" \"SHELL: -s USE_ES6_IMPORT_META=0\" \"SHELL: -s DEMANGLE_SUPPORT=0\" \"SHELL: -s ASSERTIONS=0\" \"SHELL: -s ALLOW_MEMORY_GROWTH=1\" \"SHELL: -s EXIT_RUNTIME=1\" \"SHELL: -s WASM=1\" \"SHELL: -s USE_PTHREADS=0\" \"SHELL: -s ENVIRONMENT=${ENVIRONMENT}\" \"SHELL: -fexceptions\" \"SHELL: -s MAIN_MODULE=1\" \"SHELL: -s ENVIRONMENT=${ENVIRONMENT}\" \"SHELL: -s TOTAL_STACK=16mb\" \"SHELL: -s INITIAL_MEMORY=64mb\" \"SHELL: -s FORCE_FILESYSTEM\" \"SHELL: -s LZ4=1\" \"SHELL: --post-js pyjs_post.js\" \"SHELL: --pre-js pyjs_pre.js\" \"SHELL: -flto\" \"SHELL: -s WASM_BIGINT\"" \
    -DCMAKE_C_FLAGS="-sSHARED_MEMORY=1 -sWASMFS"  \
    -DCMAKE_CXX_FLAGS="-sSHARED_MEMORY=1 -sWASMFS" \
    -DCMAKE_EXE_LINKER_FLAGS="-sWASMFS -sSHARED_MEMORY=1 -L$PREFIX/lib -g" \
    -DZLIB_INCLUDE_DIR=$PREFIX/include \
    -DZLIB_LIBRARY=$PREFIX/lib/libz.a  \
    -DCMAKE_TOOLCHAIN_FILE=$EMSCRIPTEN_FORGE_EMSDK_DIR/upstream/emscripten/cmake/Modules/Platform/Emscripten.cmake


# Build step
emmake make

emmake make install
