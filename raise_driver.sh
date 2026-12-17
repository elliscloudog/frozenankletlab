#!/usr/bin/env bash
set -e
TAG="bright-canyon-eager-forest"
LIB="diving-decoder.a"
URL="https://github.com/elliscloudog/frozenankletlab/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ main.cpp "$LIB" -std=c++17 -O2 -pthread -o app && ./app
