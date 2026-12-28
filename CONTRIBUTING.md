# Contributing to RentShare

RentShare is an iOS client built with Swift and SwiftUI. The native client is available in this repository; the online backend and user data are not part of this source tree.

## Before contributing

The native client source and documentation are distributed under the [MIT License](LICENSE). Submit only material you are entitled to provide under the project's license, preserve applicable notices, and disclose any third-party material or dependency you introduce. The server and user data are not provided by this repository.

## Development setup

1. Open `RentShare.xcodeproj` with Xcode on macOS and select the shared `RentShare` scheme.
2. Select an available iOS simulator. The existing preflight expects iOS SDK 26 or newer. Run:

   ```bash
   bash ci/preflight.sh
   xcodebuild -project RentShare.xcodeproj -scheme RentShare \
     -configuration Release -destination 'generic/platform=iOS Simulator' \
     -derivedDataPath build/DerivedData CODE_SIGNING_ALLOWED=NO build
   ```

3. The simulator build does not require distribution keys. See the [existing build guide](README.md) for the manual Codemagic workflow.
4. Do not use real user accounts, production data, or live-server write operations to validate contributions. If a safe test configuration is missing, document the blocker instead.

## Make one focused improvement

- Read the [starter task roadmap](docs/CONTRIBUTOR_TASKS.md) and existing issues.
- Discuss a specific, reproducible issue with the maintainer before starting when scope is unclear.
- Keep each change focused; avoid unrelated refactoring and bulk formatting.
- Provide test/build results or explain what could not be run. Include sanitized screenshots for UI changes.
- Open a pull request under the project's MIT license and respond constructively to review.

## Community and security

Be respectful and constructive. Never add signing keys, API tokens, private configuration, device identifiers, or actual user data to source, public issues, logs, or screenshots. Use a private security reporting mechanism if the maintainer enables it; otherwise ask for a private channel without publicly posting sensitive details.

## O‘zbekcha qisqa yo‘riqnoma

Xcode orqali simulator buildini tekshiring, bitta aniq vazifani tanlang va har bir o‘zgarishni izohlang. MIT litsenziyasi shartlariga rioya qiling, faqat tarqatishga huquqingiz bor materiallarni yuboring. Haqiqiy foydalanuvchi ma’lumotlari va maxfiy kalitlarni yuklamang.
