# Security and responsible testing

## Scope

This repository contains the RentShare iOS client. The online service, user data, private signing material and production credentials are not part of the intended contribution or test scope.

## Reporting security concerns

If GitHub private vulnerability reporting is available for this repository, use it. Otherwise, open a regular issue requesting a private contact method without posting vulnerability details, secrets or user data. Do not disclose access tokens, credentials, signing keys, data exports or identifiable information in issues, PRs, commits, screenshots or logs.

## Safe contribution testing

Use offline logic tests, synthetic fixtures, sanitized screenshots and local build checks whenever possible. A dedicated safe test backend is not yet confirmed. Do not send test writes to the live service, create accounts for testing without permission or probe the production service. If a change requires a safe test backend, document that dependency and request a test plan before executing it.

Before adding files or binary assets, review them for private configuration, credentials and third-party material. Preserve applicable licensing notices.
