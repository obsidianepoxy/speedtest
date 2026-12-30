#!/usr/bin/env bash
# Builds SpeedTest from this source tree.
# Needs: JDK 17 (javac, java), Android build-tools 34 (aapt2, d8/apksigner jars), platform android.jar (API 34).
set -euo pipefail
cd "$(dirname "$0")"
SDK=${SDK:-/path/to/android-sdk}           # <sdk>/platforms/android-34/android.jar, <sdk>/build-tools/34.0.0/*
AJ=$SDK/platforms/android-34/android.jar
BT=$SDK/build-tools/34.0.0

rm -rf build && mkdir -p build/gen build/classes build/dex

"$BT/aapt2" compile --dir app/src/main/res -o build/res.zip
"$BT/aapt2" link -o build/base.apk -I "$AJ" \
  --manifest app/src/main/AndroidManifest.xml \
  -A app/src/main/assets --min-sdk-version 24 --target-sdk-version 34 \
  --java build/gen build/res.zip

javac --release 8 -classpath "$AJ" -d build/classes \
  app/src/main/java/io/github/obsidianepoxy/speedtest/MainActivity.java \
  build/gen/io/github/obsidianepoxy/speedtest/R.java

java -Xmx600m -cp "$BT/lib/d8.jar" com.android.tools.r8.D8 --release --min-api 24 \
  --lib "$AJ" --output build/dex build/classes/io/github/obsidianepoxy/speedtest/*.class

cp build/base.apk build/unsigned.apk
(cd build/dex && zip -q ../unsigned.apk classes.dex)

"$BT/zipalign" -p -f 4 build/unsigned.apk build/aligned.apk
java -Xmx600m -jar "$BT/lib/apksigner.jar" sign \
  --ks keystore/speedtest.keystore --ks-pass pass:speedtest123 --key-pass pass:speedtest123 \
  --ks-key-alias speedtest \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true \
  --out build/SpeedTest-1.3.0.apk build/aligned.apk
java -Xmx600m -jar "$BT/lib/apksigner.jar" verify --verbose build/SpeedTest-1.3.0.apk
