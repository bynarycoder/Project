# Naira Demo

A Flutter fintech **learning prototype**, inspired by the layout and green colour of Nigerian wallet apps. This project is independent and **not affiliated with or endorsed by OPay**. All balances, credits, transfers, PIN entry and receipts are simulated. Do not enter real PINs or sensitive financial data.

## Setup

Flutter SDK (Dart 3.4+), Android SDK and/or Xcode are required. This archive contains the complete Dart app and platform configuration snippets, but **does not contain generated Android/iOS runner scaffolding** because Flutter is not available in the creation environment. From this directory:

```sh
flutter create --no-pub --platforms=android,ios --project-name naira_demo --org com.example .
python3 scripts/configure_platforms.py
```

The configuration script copies the supplied Android manifest, adds SMS to the iOS query schemes and configures Android desugaring. Review the generated platform files if your Flutter version differs. On iOS, use a physical device configured for SMS/iMessage; simulators may not support it. The generated Android runner uses compile SDK 35 and Java 17.

```sh
flutter pub get
flutter analyze
flutter test
flutter run
# Optional: flutter build apk --debug
```

`flutter create .` may change generated project files or pubspec metadata depending on the SDK. Verify that the provided dependencies and versions remain in `pubspec.yaml` before running `flutter pub get`.

## How to use

Choose **To OPay** or **To Bank** (labels are visual inspiration, not real integrations). Enter a recipient, an 11-digit Nigerian mobile number and an amount within the demo balance. For learning, any four-digit demo PIN confirms; **never enter a real PIN**. The in-memory balance decreases exactly once and a simulated transaction is added. The app requests local-notification permission when needed and tries to open the SMS composer with a clearly marked demo message. You must review and manually send or cancel the message; carrier charges may apply. On returning, view the demo receipt or retry the SMS draft. No actual bank credit, network transfer or automatic SMS is performed. Other dashboard actions are labelled placeholders.

If notification permission is denied, the transfer remains recorded and the receipt reports it. If no SMS handler is installed, the receipt can be used to retry. An SMS URL opening successfully only means a composer opened, not that a message was sent. Everything resets on process restart; backgrounding alone may not reset state. Transactions and PINs are never sent to a backend. Review Android notification permission and SMS settings on a real device.

## Architecture

`presentation → provider → use case → repository interface → local data source → immutable wallet snapshot → provider → UI`.
Notification and SMS are optional UI side effects after local debit; neither can change the wallet. Integer kobo avoids floating-point arithmetic in the wallet. The repository is an in-memory implementation suitable for learning, not financial use.

## Limitations

- No persistence, backend, authentication, actual payment processing or transaction security. Demo PIN accepts any four digits.
- Phone validation checks a common Nigerian mobile format; it does not verify that a number exists or can receive SMS.
- Test iOS and Android device behaviour, notification permissions, SMS composer availability and text encoding before using the prototype. The project has not been compiled or device-tested in its creation environment.

## GitHub Actions

The repository workflow generates platform runners, configures them, runs tests and builds a debug APK artifact. A green build does not prove SMS or notifications work on a physical phone.
