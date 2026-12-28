# Contributing to RentShare

RentShare is an iOS client built with Swift and SwiftUI. The native client is available in this repository; the online backend and user data are not part of this source tree.

## Before contributing

This repository is publicly accessible, but no license has been selected yet. Check the current licensing and contribution terms with the maintainer before submitting code or redistributing project files. Do not assume that public visibility grants permission to reuse the source.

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
- Open a pull request after contribution terms are confirmed and respond constructively to review.

## Community and security

Be respectful and constructive. Never add signing keys, API tokens, private configuration, device identifiers, or actual user data to source, public issues, logs, or screenshots. Use a private security reporting mechanism if the maintainer enables it; otherwise ask for a private channel without publicly posting sensitive details.

## O‘zbekcha qisqa yo‘riqnoma

Xcode orqali simulator buildini tekshiring, bitta aniq vazifani tanlang va har bir o‘zgarishni izohlang. Litsenziya va contribution shartlari aniqlanguncha maintainer bilan kelishing. Haqiqiy foydalanuvchi ma’lumotlari va maxfiy kalitlarni yuklamang.
