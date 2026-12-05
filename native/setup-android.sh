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
