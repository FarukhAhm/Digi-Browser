#!/bin/bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 /path/to/Digi-Browser.app" >&2
    exit 2
fi

app_path="$1"
framework="$app_path/Contents/Frameworks/PySide6/Qt/lib/QtWebEngineCore.framework"
versions="$framework/Versions"
misplaced="$versions/Resources"
versioned="$versions/A"
repaired=0

if [ ! -d "$framework" ]; then
    echo "QtWebEngineCore.framework was not found in $app_path" >&2
    exit 1
fi

if [ -d "$misplaced/Resources" ]; then
    ditto "$misplaced/Resources" "$versioned/Resources"
    rm -rf "$misplaced/Resources"
    repaired=1
fi

if [ -d "$misplaced/Helpers" ]; then
    mkdir -p "$versioned/Helpers"
    ditto "$misplaced/Helpers" "$versioned/Helpers"
    rm -rf "$misplaced/Helpers"
    repaired=1
fi

if [ -d "$misplaced" ]; then
    rmdir "$misplaced"
fi

helper="$versioned/Helpers/QtWebEngineProcess.app/Contents/MacOS/QtWebEngineProcess"
resources="$versioned/Resources"

if [ ! -x "$helper" ] || [ ! -f "$resources/icudtl.dat" ]; then
    echo "QtWebEngine helper or resources are missing from $versioned" >&2
    exit 1
fi

if [ "$repaired" -eq 1 ]; then
    codesign --force --deep --sign - "$app_path"
fi

codesign --verify --deep --strict "$app_path"
