#!/usr/bin/env bash
# Kullanım: bash tool/gokyuzu_deneme/derle.sh [arm64|x64]   (arm64 telefon, x64 emülatör)
set -euo pipefail
kok="$(cd "$(dirname "$0")/../.." && pwd -W 2>/dev/null || pwd)"
cd "$kok/android"
export JAVA_HOME="C:/Program Files/Android/Android Studio/jbr"
tanim() { printf '%s' "$1" | base64 -w0; }
D="$(tanim DEV_TOOLS=true),$(tanim RC_ANDROID_KEY=kapali),$(tanim RC_IOS_KEY=kapali)"
tur="${1:-arm64}"
./gradlew --init-script ../tool/gokyuzu_deneme/deneme.gradle app:assembleRelease \
  -Ptarget="$kok/lib/main_gokyuzu.dart" -Ptarget-platform="android-$tur" \
  -Pdart-defines="$D" --max-workers=6 --console=plain -q
mkdir -p ../build/gokyuzu_apk
cp ../build/app/outputs/flutter-apk/app-release.apk "../build/gokyuzu_apk/betaller-yeni-$tur.apk"
ls -la "../build/gokyuzu_apk/betaller-yeni-$tur.apk"
