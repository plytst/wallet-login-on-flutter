# Flutter Dart project: Mobile Wallet Face Login with the FaceOnLive SDK

> Sign in to a mobile wallet with a live face check.

**Engine:** Flutter plugin, on device  
**Deployment:** Offline on device  
**Language:** Dart  
**SDK repo:** [Face-Recognition-SDK-Flutter](https://github.com/FaceOnLive/Face-Recognition-SDK-Flutter)

## How it works

```
Camera  ->  App (Dart)  ->  FaceOnLive engine on device  ->  decision
```

The SDK does the biometric work on-premise. This project only moves data between the screen and the SDK and turns the result into a decision.

## Run it

1. Run `flutter pub get`.
2. Point the `face_recognition_sdk` path dependency at the plugin.
3. Run `flutter run` on an Android or iOS device.

## Troubleshooting

- **Activation fails.** Licenses are bound to the app ID or bundle ID. Check that the key was issued for this app.
- **UI freezes.** Run engine calls on a background thread, never the main thread.

## Files

- `lib/main.dart`
- `lib/checker.dart`
- `pubspec.yaml`

## About the use case

Face login replaces passwords for low-risk actions. Ask for a stronger check before large transfers.

## Feedback

Found something off? Open an issue here. Engine questions belong in [Face-Recognition-SDK-Flutter](https://github.com/FaceOnLive/Face-Recognition-SDK-Flutter).
