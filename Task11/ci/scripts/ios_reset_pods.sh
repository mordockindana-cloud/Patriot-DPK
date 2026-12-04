#!/usr/bin/env bash
set -euo pipefail

cd ios
rm -rf Pods Podfile.lock .symlinks
pod cache clean --all
pod repo update
pod install
cd ..

flutter run
