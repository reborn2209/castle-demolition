#!/bin/sh
# STGのアーカイブを作る。例: BUILD_NUMBER=2 npm run ios:archive:stg
set -eu
npm run ios:sync
exec xcodebuild -project ios/App/App.xcodeproj -scheme App -configuration Release \
  -destination 'generic/platform=iOS' -allowProvisioningUpdates \
  -archivePath "${ARCHIVE_PATH:-$HOME/Library/Developer/Xcode/Archives/$(date +%F)/Castle Demolition STG $(date +%H.%M.%S).xcarchive}" \
  CURRENT_PROJECT_VERSION="${BUILD_NUMBER:-1}" "$@" archive
