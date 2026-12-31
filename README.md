# GoKemet AR prototype

[![iOS build](https://github.com/AH-WAEL/AR_test/actions/workflows/ios.yml/badge.svg)](https://github.com/AH-WAEL/AR_test/actions/workflows/ios.yml)

A small Flutter app I built to test augmented reality on real phones for GoKemet, our graduation project at Cairo University (an AR tourism app for Egypt, team of 4, in progress). It runs on Android with ARCore and on iPhone with ARKit.

This is a prototype for answering technical questions, not the GoKemet product.

## What it does

- **Image tracking:** recognises printed images, places a 3D model on them, and moves the model back if the image shifts by more than 3 cm.
- **Surface placement:** detects horizontal surfaces and places a model where you tap.
- **Live status:** shows on screen what is being tracked, how many detections there were and how often the model was re-placed.

## What we learned

- iOS drew the same test model about 100 times larger than Android, so the app uses a separate scale for each platform.
- The Flutter AR plugin has limits that led the team to plan Unity for the AR screen.

## iOS build pipeline

[ios.yml](.github/workflows/ios.yml) builds the app on a GitHub Actions macOS runner, so nobody needs a Mac to get an iPhone build:

1. Install Flutter, with caching for Flutter and CocoaPods
2. Build the release app without code signing
3. Save the unsigned IPA as a downloadable artifact

The pipeline only builds. It doesn't sign or deploy the app.

## Run it

You need Flutter 3.50 or later and a physical phone that supports ARCore or ARKit.

```bash
flutter pub get
flutter run
```

Point the camera at a printed copy of one of the pictures in [Images](Images). To try surface placement instead, change the home page in `lib/main.dart` to `ArTestPage`.

Run the widget tests with `flutter test`.

## Code

| File | Purpose |
|---|---|
| `lib/image_test.dart` | Image tracking page (the default) |
| `lib/main.dart` | App start and surface placement page |
| `.github/workflows/ios.yml` | iOS build workflow |

The AR features use the open source [ar_flutter_plugin_plus](https://pub.dev/packages/ar_flutter_plugin_plus). The duck model comes from the [Khronos glTF sample models](https://github.com/KhronosGroup/glTF-Sample-Models).
