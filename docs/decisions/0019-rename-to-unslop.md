# 0019: Rename to Unslop

**Status:** accepted (2026-12-29). The maintainer chose the name, the new app identity, the repo rename and the new mark.

## Context
The project was called Social Rewind. The maintainer wanted a complete rebrand to **Unslop** before any App Store release, while renaming is still cheap.

## Decision
- **Name everywhere.** "Social Rewind" becomes "Unslop" in the app, extensions, docs and rule packs. Code names follow: the app target and folder `Unslop`, the Swift package `UnslopCore`, the engine bundles `unslop-page.js` and `unslop-isolated.js`, the isolated `WKContentWorld` "Unslop", the `unslop` message handler, `UnslopAndroid`, and the `UNSLOP_` build settings (`UNSLOP_BUNDLE_PREFIX`, `UNSLOP_APP_GROUP`, `UNSLOP_NO_SCREEN_TIME`, Info.plist key `UnslopAppGroupIdentifier`).
- **New app identity.** Bundle ID prefix `app.unslop`, App Group `group.app.unslop`, URL scheme `unslop://`, Screen Time stores `unslop` and `unslopFocus`. No migration: there's no App Store release yet, so an existing development or TestFlight install stays a separate app. Delete it to clear its shields.
- **Repo.** `yarbschris/social-rewind` is now `yarbschris/unslop`. Opt-in rule refresh fetches `https://raw.githubusercontent.com/yarbschris/unslop/main/rules/<platform>.json`. GitHub redirects the old URLs, but nothing in the app relies on that.
- **Mark.** The crop marks stay, around a single focus dot instead of two rewind chevrons: one thing you chose, in focus, nothing else. Blue ground and cream mark are unchanged (ADR 0016).

## Consequences
- Contributors with a `Local.xcconfig` must rename `SR_BUNDLE_PREFIX` to `UNSLOP_BUNDLE_PREFIX`, or their override is silently ignored.
- Earlier ADRs were updated to the new names so they match the code. Before this ADR they said Social Rewind.
- `app.unslop` has to be registered on the maintainer's team, and TestFlight uploads (`scripts/testflight.sh`) need a new App Store Connect app record for it. Any Family Controls distribution entitlement request applies per bundle ID, so it must be made for the new IDs.
