#!/usr/bin/env python3
"""Apply the required platform settings after `flutter create` generates runners."""
from pathlib import Path
import plistlib
import shutil

root = Path(__file__).resolve().parents[1]
android = root / 'android/app'
shutil.copyfile(root / 'platform_snippets/AndroidManifest.xml', android / 'src/main/AndroidManifest.xml')
plist = root / 'ios/Runner/Info.plist'
if plist.exists():
    with plist.open('rb') as f:
        data = plistlib.load(f)
    schemes = data.setdefault('LSApplicationQueriesSchemes', [])
    if 'sms' not in schemes:
        schemes.append('sms')
    with plist.open('wb') as f:
        plistlib.dump(data, f, sort_keys=False)

kts = android / 'build.gradle.kts'
groovy = android / 'build.gradle'
if kts.exists():
    text = kts.read_text()
    text = text.replace('compileSdk = flutter.compileSdkVersion', 'compileSdk = 35')
    if 'isCoreLibraryDesugaringEnabled = true' not in text:
        if 'compileOptions {' not in text:
            raise SystemExit('Could not find Kotlin compileOptions; configure desugaring manually.')
        text = text.replace('compileOptions {', 'compileOptions {\n        isCoreLibraryDesugaringEnabled = true', 1)
    text = text.replace('JavaVersion.VERSION_11', 'JavaVersion.VERSION_17')
    text = text.replace('jvmTarget = JavaVersion.VERSION_11.toString()', 'jvmTarget = JavaVersion.VERSION_17.toString()')
    if 'desugar_jdk_libs' not in text:
        text += '\n\ndependencies {\n    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")\n}\n'
    kts.write_text(text)
elif groovy.exists():
    text = groovy.read_text().replace('compileSdk flutter.compileSdkVersion', 'compileSdk 35')
    if 'coreLibraryDesugaringEnabled true' not in text:
        if 'compileOptions {' not in text:
            raise SystemExit('Could not find Groovy compileOptions; configure desugaring manually.')
        text = text.replace('compileOptions {', 'compileOptions {\n        coreLibraryDesugaringEnabled true', 1)
    text = text.replace('JavaVersion.VERSION_11', 'JavaVersion.VERSION_17')
    if 'desugar_jdk_libs' not in text:
        text += "\n\ndependencies {\n    coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.1.4'\n}\n"
    groovy.write_text(text)
else:
    raise SystemExit('Android runner not found. Run flutter create first.')
print('Configured Android manifest, desugaring, and iOS SMS query.')
