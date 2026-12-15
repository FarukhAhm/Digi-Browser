
#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "Building Digi-Browser..."

source .venv-mac/bin/activate

pyinstaller --clean --noconfirm Digi-Browser.spec
bash ./fix_qtwebengine_bundle.sh "dist/Digi-Browser.app"

echo "Preparing DMG..."

rm -rf dmg-staging
mkdir -p dmg-staging release

ditto dist/Digi-Browser.app dmg-staging/Digi-Browser.app

ln -s /Applications dmg-staging/Applications

hdiutil create \
  -volname "Digi-Browser Installer" \
  -srcfolder dmg-staging \
  -ov \
  -format UDZO \
  release/Digi-Browser.dmg

echo "Verifying DMG..."

hdiutil verify release/Digi-Browser.dmg

echo "Build completed successfully!"
echo "DMG: release/Digi-Browser.dmg"

#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "Building Digi-Browser..."

source .venv-mac/bin/activate

pyinstaller --clean --noconfirm Digi-Browser.spec

echo "Preparing DMG..."

rm -rf dmg-staging
mkdir -p dmg-staging release

ditto dist/Digi-Browser.app dmg-staging/Digi-Browser.app

ln -s /Applications dmg-staging/Applications

hdiutil create \
  -volname "Digi-Browser Installer" \
  -srcfolder dmg-staging \
  -ov \
  -format UDZO \
  release/Digi-Browser.dmg

echo "Verifying DMG..."

hdiutil verify release/Digi-Browser.dmg

echo "Build completed successfully!"
echo "DMG: release/Digi-Browser.dmg"






