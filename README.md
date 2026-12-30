# Speed Test 1.3.0 (build 6)

Package: io.github.obsidianepoxy.speedtest — minSdk 24, targetSdk 34 — permission: INTERNET only.

Tree
- app/src/main/assets/index.html — the whole UI and the speed test logic (WebView page, fonts inlined).
- app/src/main/java/io/github/obsidianepoxy/speedtest/MainActivity.java — single Activity hosting the WebView;
  it stops the test on onPause and sends every non-app link to the phone's browser.
- app/src/main/res/drawable/ic_launcher_foreground.xml — adaptive icon foreground (vector).
- app/src/main/res/mipmap-*-v4/ic_launcher.png — legacy launcher icons (48..192 px).
- app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml — adaptive icon (API 26+).
- app/src/main/AndroidManifest.xml, res/values/* — manifest, strings, colours, theme.
- keystore/speedtest.keystore — signing key (store pass and key pass: speedtest123, alias speedtest).
- build.sh — full build: aapt2 compile/link -> javac -> d8 -> zipalign -> apksigner.

What changed in 1.3.0
- Package renamed to io.github.obsidianepoxy.speedtest.
- Footer: "Made by obsidianepoxy (https://obsidianepoxy.github.io)" opens in the external browser.
- Icon: smaller gauge (65 % of the visible 72dp, 12.6dp side margins, 18.5dp top/bottom margins),
  max radius 28.2 of the 36dp circle mask, inside the 66dp safe zone; adaptive + legacy icons.
- Fonts: Inter (300-900) and JetBrains Mono (500/700) subset to Latin and embedded as woff2 data URIs —
  no network font requests at all.
- Logs: every finished test is saved in localStorage (key speedtest.log.v1, newest first, max 50),
  shown in the Logs sheet with a two-tap Clear log button.
- Unchanged: 300 MB per-test cap, Reset, About sheet, background stop, readout auto-fit.

Build: set SDK=/path/to/android-sdk (platforms/android-34 + build-tools/34.0.0), JDK 17, then run ./build.sh
