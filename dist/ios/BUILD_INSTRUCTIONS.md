# Quick Build Guide for iOS

## When You Have a Mac:

### Method 1: Using Flutter CLI (Easiest)

```bash
# Navigate to project directory
cd /path/to/ACIYLS2025/v3

# Build IPA
flutter build ipa

# The IPA file will be in:
# build/ios/ipa/aciyls_responder_app.ipa
```

### Method 2: Using Xcode (More Control)

1. Open project:
   ```bash
   open ios/Runner.xcworkspace
   ```

2. In Xcode:
   - Select "Any iOS Device" as target
   - Product → Archive
   - Wait for archive
   - Window → Organizer
   - Select archive → Distribute App
   - Choose distribution method

3. Export IPA:
   - Follow Xcode's distribution wizard
   - Choose save location
   - IPA will be exported

## After Building:

1. Copy IPA to this folder:
   ```bash
   cp build/ios/ipa/aciyls_responder_app.ipa dist/ios/FloodLink-Responder-App-v1.0.ipa
   ```

2. Share the IPA file with testers

## For TestFlight Distribution:

```bash
# Build and upload to TestFlight
flutter build ipa --release
# Then upload via Xcode Organizer or App Store Connect website
```

## Troubleshooting:

- **Signing errors:** Make sure you have a valid Apple Developer account
- **Device not found:** Register device UDID in Apple Developer portal
- **Build fails:** Run `flutter clean` then `flutter pub get`
