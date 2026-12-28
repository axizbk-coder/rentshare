# Starter task roadmap

These are concrete candidate tasks reviewed against the current source. They are not assigned to anyone and do not represent completed work. Contributions are welcome under the MIT License. Prefer tasks that can be verified offline; do not use the live backend or real accounts for tests.

## 1. Improve accessibility of the navigation tabs

- File: `RentShare/GlassNavigation.swift`, `item(_:_:_:)`.
- Current: the tab label is a fixed 9-point font and limited to one line; the selected state already adds an accessibility trait.
- Goal: support larger text and keep all five tab actions legible and reachable. Preserve the existing selected-state behavior and Reduce Motion support.
- Verify: VoiceOver labels and selection, large accessibility text sizes, and simulator screenshots in all three languages.

## 2. Add the first offline regression tests

- Files: `RentShare.xcodeproj/project.pbxproj`, `RentShare/GlassNavigation.swift`.
- Current: the project defines only the app target; navigation validates page identifiers inside `OnlineNavigation.select(_:)`.
- Goal: extract a small pure navigation-validation function and introduce an XCTest target covering accepted and rejected identifiers without connecting to the live service.
- Verify: tests run locally on a simulator, no production network or user data required.

## 3. Localize native file-share error feedback

- File: `RentShare/OnlineRentShare.swift`; inspect file export and `imageResult` handling.
- Current: native file-save failure strings are English. Other native screens use Uzbek, Russian and English.
- Goal: review how the result is rendered, then localize user-visible messages for all three languages without changing the bridge's expected result contract.
- Verify: simulated local save failure in each language; no real user files or identifying data.

## 4. Improve simulator validation diagnostics

- Files: `ci/preflight.sh`, `codemagic.yaml`, and the shared `RentShare` Xcode scheme.
- Current: preflight lints the project, privacy resources and localized InfoPlist files; the unsigned workflow checks the simulator app privacy-manifest artifact.
- Goal: document common preflight failure causes with specific corrective steps; improve diagnostics when a required resource is missing while retaining the existing checks.
- Verify: shell syntax, controlled missing-resource scenario on macOS, and an unsigned simulator build when available.

## Maintainer readiness

- Preserve the MIT license and applicable third-party notices; verify rights for newly introduced material.
- Establish a safe test mode that does not write to the live backend.
- Review PRs for meaningful improvements, test evidence and privacy. Merge only changes that pass review.
- Track unique external contributors with merged PRs, not stars, self-PRs, or artificial activity.
