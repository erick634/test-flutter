# NFC Reader App

A Flutter application for reading NFC tags with a modern interface and dark theme.

## Features

✨ **Main Features:**
- 📱 NFC tag reading (NDEF)
- 🎯 Circular scan button (200x200px) with purple color (#6200EE)
- 🔍 Tag UID display
- 📝 Reading and displaying NDEF records
- ⏳ Loading state during scan
- ❌ Robust error handling
- 🌙 Material Design with dark theme
- 📦 State management with StatefulWidget

## Requirements

- Flutter SDK (>=3.0.0)
- Device with NFC support
- Android 5.0+ or iOS 13.0+

## Installation

1. Clone the repository or copy the files
2. Run the command to install dependencies:

```bash
flutter pub get
```

3. For Android, make sure NFC permissions are configured in `AndroidManifest.xml`
4. For iOS, configure `Info.plist` with NFC permissions and add the NFC capability to your project in Xcode

## Running the App

```bash
flutter run
```

## Additional Configuration

### Android

NFC permissions are already configured in the `android/app/src/main/AndroidManifest.xml` file.

### iOS

1. Open the project in Xcode
2. Select the "Runner" target
3. Go to "Signing & Capabilities"
4. Click "+ Capability"
5. Add "Near Field Communication Tag Reading"

The `Info.plist` settings are already configured.

## How to Use

1. Open the application
2. Tap the circular purple button with the NFC icon
3. Bring an NFC tag close to the device
4. The tag data (UID and NDEF records) will be displayed in a card below the button

## Error Handling

The app handles the following scenarios:
- ✅ NFC not available on device
- ✅ No tag found
- ✅ Error reading tag
- ✅ Tag without NDEF records
- ✅ NFC session error

## Project Structure

```
lib/
  └── main.dart          # Main app code
android/
  └── app/src/main/
      └── AndroidManifest.xml  # Android configuration
ios/
  └── Runner/
      └── Info.plist     # iOS configuration
pubspec.yaml             # Project dependencies
```

## Dependencies

- `nfc_manager: ^4.1.1` - NFC management

## Notes

- On iOS devices, NFC only works from iPhone 7 or later
- Some NFC tags may not have NDEF records
- The app displays the tag UID even when there are no NDEF records available

## License

This project is provided as is, without warranties.
