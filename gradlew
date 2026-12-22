#!/usr/bin/env sh
# Lightweight Gradle bootstrapper for Codemagic. Downloads Gradle 8.9 if not cached.
set -eu
GRADLE_VERSION="8.9"
GRADLE_HOME_DIR="${GRADLE_USER_HOME:-$HOME/.gradle}/arya-gradle"
GRADLE_BIN="$GRADLE_HOME_DIR/gradle-$GRADLE_VERSION/bin/gradle"
if [ ! -x "$GRADLE_BIN" ]; then
  mkdir -p "$GRADLE_HOME_DIR"
  ZIP="$GRADLE_HOME_DIR/gradle-$GRADLE_VERSION-bin.zip"
  curl -fL "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip" -o "$ZIP"
  unzip -q -o "$ZIP" -d "$GRADLE_HOME_DIR"
fi
exec "$GRADLE_BIN" "$@"
