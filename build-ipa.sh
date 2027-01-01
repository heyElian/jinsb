#!/bin/sh
# Local unsigned IPA build (macOS + Xcode). Mirrors .github/workflows/build-ipa.yml.
# Usage: ./build-ipa.sh   ->  ./jinsb.ipa (unsigned; sign it yourself before installing)
set -e
cd "$(dirname "$0")"

python3 tools/make_source.py source --inline jinsb/default_source.json
python3 tools/make_stay.py

xcodebuild -project jinsb.xcodeproj -target jinsb -configuration Debug \
    -sdk iphoneos -derivedDataPath build \
    ARCHS=arm64e ONLY_ACTIVE_ARCH=NO \
    CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" \
    DEVELOPMENT_TEAM="" PRODUCT_BUNDLE_IDENTIFIER=com.34306.jinsb \
    build

APP=$(find build -name 'jinsb.app' -type d | head -1)
test -n "$APP"
rm -rf Payload jinsb.ipa
mkdir Payload
cp -R "$APP" Payload/
zip -qry jinsb.ipa Payload
rm -rf Payload
ls -lh jinsb.ipa
