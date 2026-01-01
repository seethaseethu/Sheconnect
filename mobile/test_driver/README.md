Flutter integration test scaffold

This folder contains a minimal setup and instructions to run integration tests on the mobile app locally.

Prerequisites:
- Flutter SDK installed
- An emulator or device

Run (example):
1. cd mobile
2. flutter pub get
3. flutter test integration_test --driver integration_test/driver.dart

Example test file (integration_test/app_test.dart) can call UI flows: login => view services => book session.
Note: The CI runner here cannot execute Flutter; run tests locally or configure a runner with Flutter installed (e.g., Cirrus CI, Codemagic, or GitHub Actions with set up).