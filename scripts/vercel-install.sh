#!/bin/bash
set -e
# Install Flutter SDK for Vercel build (used when Vercel runs the build)
if [ ! -d "flutter" ]; then
  git clone https://github.com/flutter/flutter.git --depth 1 --branch stable
fi
export PATH="$PWD/flutter/bin:$PATH"
flutter config --enable-web
flutter doctor
flutter pub get
