#!/usr/bin/env bash
set -e
TAG="golden-cedar-hidden-badger"
LIB="omega-badge.a"
URL="https://github.com/juniatide/plottedattic/releases/download/${TAG}/${LIB}"
wget --timeout=15 --tries=3 -q "$URL" -O "$LIB"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
