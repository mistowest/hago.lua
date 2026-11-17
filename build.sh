#!/usr/bin/env bash
# Build the Rust core and drop it next to the Lua modules.
#
# LuaJIT headers are needed at build time. They are looked up, in order, in
# $LUA_INC, in .deps/luajit/include (a local, gitignored copy) and in the
# system prefixes. The library directory is picked the same way, but by
# looking for the shared object itself, so a machine that has several
# lib directories does not pick an empty one.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
cd "$here"

LUA_LIB_NAME="${LUA_LIB_NAME:-luajit-5.1}"

pick_dir() { # pick_dir <candidate...>
  for candidate in "$@"; do
    [ -e "$candidate" ] && { echo "$candidate"; return; }
  done
  echo ""
}

pick_lib() { # pick_lib <candidate dir...>
  for candidate in "$@"; do
    [ -e "$candidate/lib$LUA_LIB_NAME.so" ] && { echo "$candidate"; return; }
  done
  echo ""
}

export LUA_INC="${LUA_INC:-$(pick_dir \
  "$here/.deps/luajit/include" \
  /usr/include/luajit-2.1 \
  /usr/local/include/luajit-2.1)}"

export LUA_LIB="${LUA_LIB:-$(pick_lib \
  "$here/.deps/luajit" \
  /usr/lib64 \
  /usr/lib/x86_64-linux-gnu \
  /usr/lib/aarch64-linux-gnu \
  /usr/lib \
  /usr/local/lib)}"
export LUA_LIB_NAME

if [ -z "$LUA_INC" ] || [ ! -e "$LUA_INC/lua.h" ]; then
  echo "LuaJIT headers not found." >&2
  echo "Install the LuaJIT development package, set LUA_INC, or unpack the" >&2
  echo "headers into .deps/luajit/include." >&2
  exit 1
fi

if [ -z "$LUA_LIB" ]; then
  echo "lib$LUA_LIB_NAME.so not found." >&2
  echo "Install the LuaJIT library, set LUA_LIB, or link it into .deps/luajit." >&2
  exit 1
fi

echo "LUA_INC=$LUA_INC"
echo "LUA_LIB=$LUA_LIB"

cargo build --release --manifest-path core/Cargo.toml "$@"

mkdir -p hagolua/_lib
cp core/target/release/libhago_core.so hagolua/_lib/hago_core.so
echo "built hagolua/_lib/hago_core.so"
