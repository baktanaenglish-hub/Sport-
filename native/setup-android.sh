#!/bin/sh
# Run from repo root after `npx cap add android`.
set -e
J=android/app/src/main/java/com/baktana/shortworkout
cp native/ApkInstallerPlugin.java native/MainActivity.java "$J/"
mkdir -p android/app/src/main/res/xml
cp native/file_paths.xml android/app/src/main/res/xml/file_paths.xml
M=android/app/src/main/AndroidManifest.xml
grep -q REQUEST_INSTALL_PACKAGES "$M" || sed -i 's#</manifest>#    <uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES" />\n</manifest>#' "$M"
grep -q 'fileprovider' "$M" || { echo "FileProvider missing in manifest"; exit 1; }
# Sign with the committed key explicitly (so every build has the same signature)
cp debug.keystore android/app/debug.keystore
G=android/app/build.gradle
grep -q "^android {" "$G" || { echo "android block not found"; exit 1; }
sed -i '0,/^android {/s//android {\n    signingConfigs {\n        debug {\n            storeFile file("debug.keystore")\n            storeType "pkcs12"\n            storePassword "android"\n            keyAlias "androiddebugkey"\n            keyPassword "android"\n        }\n    }/' "$G"
