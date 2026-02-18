#!/bin/bash
set -e
export PATH="$PWD/flutter/bin:$PATH"
flutter build web --release --base-href "/"
