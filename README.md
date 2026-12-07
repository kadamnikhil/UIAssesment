# ui_assessment

Cosmic journal app with three screens: Home, Journal, and Insights.

## Before you start

1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Open Android Studio or Xcode and start one phone emulator.
3. Stay online the first time you run the app. It downloads the Outfit font.

## Run the app

Open a terminal in this folder, then run these commands one by one:

```bash
flutter pub get
```

```bash
flutter devices
```

```bash
flutter run
```

- `flutter pub get` downloads the packages.
- `flutter devices` shows the phones you can use.
- `flutter run` opens the app on that phone.

If more than one phone is listed, use the id from `flutter devices`:

```bash
flutter run -d emulator-5554
```

Replace `emulator-5554` with the id shown on your machine.

## Optional checks

```bash
flutter analyze
```

```bash
flutter test
```
