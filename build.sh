#!/usr/bin/env bash
# Build the Rust core and drop it next to the Lua modules.
#
# LuaJIT headers are needed at build time. The script looks for them, in order,
# in $LUA_INC, in .deps/luajit/include (a local, gitignored copy) and in the
# system prefix.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
cd "$here"

pick() { # pick <var> <candidate...>
  local name="$1"; shift
  if [ -n "${!name:-}" ]; then echo "${!name}"; return; fi
  for candidate in "$@"; do
    [ -e "$candidate" ] && { echo "$candidate"; return; }
  done
  echo ""
}

export LUA_INC="$(pick LUA_INC \
  "$here/.deps/luajit/include" \
  /usr/include/luajit-2.1 \
  /usr/local/include/luajit-2.1)"
export LUA_LIB="$(pick LUA_LIB \
  "$here/.deps/luajit" \
  /usr/lib64 /usr/lib /usr/local/lib)"
export LUA_LIB_NAME="${LUA_LIB_NAME:-luajit-5.1}"

if [ -z "$LUA_INC" ]; then
  echo "LuaJIT headers not found." >&2
  echo "Install luajit-devel, or unpack the headers into .deps/luajit/include." >&2
  exit 1
fi

echo "LUA_INC=$LUA_INC"
echo "LUA_LIB=$LUA_LIB"

cargo build --release --manifest-path core/Cargo.toml "$@"

mkdir -p hagolua/_lib
cp core/target/release/libhago_core.so hagolua/_lib/hago_core.so
echo "built hagolua/_lib/hago_core.so"
