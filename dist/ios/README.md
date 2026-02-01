# FloodLink Responder App - iOS Installation

## IPA File
**File Name:** `FloodLink-Responder-App-v1.0.ipa` (to be built)  
**Size:** ~50-60 MB (estimated)  
**Version:** 1.0.0

## ⚠️ Important Note
**IPA files cannot be built on Windows.** You need a Mac with Xcode to build iOS apps.

## Building the IPA File (Requires Mac)

### Prerequisites:
1. **Mac computer** with macOS installed
2. **Xcode** (latest version from Mac App Store)
3. **Apple Developer Account** (free or paid)
   - Free account: Can build and test on your own device
   - Paid account ($99/year): Can distribute via App Store or TestFlight

### Build Steps:

1. **Open the project in Xcode:**
   ```bash
   cd /path/to/project
   open ios/Runner.xcworkspace
   ```

2. **Configure signing:**
   - Select the Runner target
   - Go to "Signing & Capabilities"
   - Select your Apple Developer team
   - Xcode will automatically manage certificates

3. **Build for device/TestFlight:**
   - In Xcode: Product → Archive
   - Wait for the archive to complete
   - In Organizer window: Click "Distribute App"
   - Choose distribution method:
     - **Ad Hoc:** For specific devices (requires device UDIDs)
     - **App Store Connect:** For App Store or TestFlight
     - **Development:** For testing on your device

4. **Or use Flutter command:**
   ```bash
   # Build IPA for device
   flutter build ipa
   
   # The IPA will be in: build/ios/ipa/
   ```

## Distribution Methods

### Option 1: TestFlight (Recommended for Beta Testing)
- Upload IPA to App Store Connect
- Add testers via email
- Testers install TestFlight app and receive invitation
- **Best for:** Sharing with multiple testers

### Option 2: Ad Hoc Distribution
- Build IPA with device UDIDs registered
- Share IPA file directly
- Recipients need to install via iTunes/Finder
- **Best for:** Limited number of specific devices

### Option 3: App Store
- Submit IPA to App Store Connect
- Go through App Review process
- Available to all users via App Store
- **Best for:** Public release

### Option 4: Enterprise Distribution
- Requires Enterprise Developer Account ($299/year)
- Can distribute internally without App Store
- **Best for:** Large organizations

## Installation Instructions (For Recipients)

### Via TestFlight:
1. Install "TestFlight" app from App Store
2. Accept invitation email
3. Open TestFlight and install the app

### Via Ad Hoc IPA:
1. Connect iPhone to Mac
2. Open Finder (or iTunes on older macOS)
3. Select your device
4. Drag IPA file to install
5. Trust the developer certificate on iPhone:
   - Settings → General → VPN & Device Management
   - Tap developer certificate → Trust

## System Requirements
- iOS 12.0 or higher
- iPhone 6s or newer
- Minimum 100 MB free storage
- Internet connection (for full functionality)

## Features
- Responder Dashboard
- Live Map with SOS alerts
- AI Match system
- Training modules
- Community Hub with Leaderboard
- Citizen/Victim mode

## Current Status
⚠️ **IPA file not yet built** - Requires Mac with Xcode

The Flutter project is iOS-ready. All iOS configuration is in the `ios/` folder.
Once you have access to a Mac, you can build the IPA following the steps above.

---
**Note:** The app code is cross-platform and already configured for iOS.
The `ios/` folder contains all necessary iOS project files.
