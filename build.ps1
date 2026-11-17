#!/usr/bin/env pwsh
# Build the Rust core on Windows and drop hago_core.dll next to the Lua modules.
#
#   .\build.ps1
#
# Nothing else is needed at build time: mlua writes the import table for
# `lua51.dll` itself (raw-dylib, Rust 1.71+), so LuaJIT headers and an import
# library are not required. At run time the DLL binds to `lua51.dll` - the
# library `luajit.exe` already loaded - so keep it next to the executable or on
# PATH.
#
#   .\build.ps1 -Link -LuaJit C:\luajit
#
# links against an explicit `lua51.lib` instead, for a toolchain older than
# raw-dylib or a LuaJIT build you prefer to resolve by hand.

[CmdletBinding()]
param(
    [string]$LuaJit = $env:LUAJIT_DIR,
    [string]$LuaLibName = $(if ($env:LUA_LIB_NAME) { $env:LUA_LIB_NAME } else { "lua51" }),
    [switch]$Link,
    [switch]$DebugBuild
)

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $here

function Find-Library([string]$Root, [string]$Name) {
    if (-not $Root) { return $null }
    foreach ($Candidate in @(
        (Join-Path $Root "lib"),
        (Join-Path $Root "lib\msvc"),
        (Join-Path $Root "src"),
        $Root
    )) {
        if (Test-Path (Join-Path $Candidate "$Name.lib")) { return $Candidate }
    }
    return $null
}

try {
    if ($Link -or $LuaJit) {
        $libDir = $env:LUA_LIB
        if (-not $libDir) { $libDir = Find-Library $LuaJit $LuaLibName }
        if (-not $libDir) {
            throw @"
$LuaLibName.lib not found under '$LuaJit'.
Pass -LuaJit C:\path\to\LuaJIT (the directory that contains src\ or lib\),
or set LUA_LIB to the directory that holds the import library.
"@
        }
        $env:LUA_LIB = $libDir
        $env:LUA_LIB_NAME = $LuaLibName
        Write-Host "LUA_LIB=$libDir"
        Write-Host "LUA_LIB_NAME=$LuaLibName"
    }

    $cargoArgs = @("build", "--manifest-path", "core/Cargo.toml")
    $buildProfile = "release"
    if ($DebugBuild) {
        $buildProfile = "debug"
    } else {
        $cargoArgs += "--release"
    }

    & cargo @cargoArgs
    if ($LASTEXITCODE -ne 0) { throw "cargo build failed" }

    $dll = Join-Path $here "core\target\$buildProfile\hago_core.dll"
    if (-not (Test-Path $dll)) { throw "missing $dll" }

    $target = Join-Path $here "hagolua\_lib"
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    Copy-Item -Force $dll (Join-Path $target "hago_core.dll")

    $size = "{0:N0} KB" -f ((Get-Item $dll).Length / 1KB)
    Write-Host "==> hagolua\_lib\hago_core.dll ($size)"
} finally {
    Pop-Location
}
