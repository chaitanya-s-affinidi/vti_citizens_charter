# Citizen app

Flutter mobile app. **This is where you start.**

Right now a citizen in AP messages a WhatsApp number when their street light is dead. This
replaces that with a real app, and unlike WhatsApp it keeps a public record of what happened
next.

## Screens to build

Open each one in a browser to see exactly what it should look like. They are real HTML, just
double-click them.

| Order | Screen | Mockup |
|---|---|---|
| 1 | Report an issue - photo, voice note, location, category | [`citizen-report.html`](../../../product/mockups/citizen-report.html) |
| 2 | Receipt - "seen by 847 people, officer responded in 3 days" | [`citizen-receipt.html`](../../../product/mockups/citizen-receipt.html) |
| 3 | My reports - list of what you have reported, with status | [`citizen-myreports.html`](../../../product/mockups/citizen-myreports.html) |
| 4 | Confirm the fix - they say it is fixed, is it really | [`citizen-confirm.html`](../../../product/mockups/citizen-confirm.html) |
| 5 | Onboarding - identity check | [`citizen-onboard.html`](../../../product/mockups/citizen-onboard.html) |

Build them in that order. Screen 5 is last and for now it is just a screen with a button
that does nothing - the real identity work is phase 2.

## Getting started

```bash
cd engg/frontend/citizen-app
flutter create .
flutter run
```

Then build screen 1. Get it looking right and working before you touch screen 2.

## What "done" looks like for phase 1

- All 5 screens exist and you can navigate between them.
- Runs on a real phone or an emulator.
- Tapping submit on the report screen adds something to the "my reports" list.
- It looks close to the mockups. Close, not pixel perfect.

## Out of scope - do not build these yet

- Any backend call. No HTTP, no API.
- Real login, real Aadhaar, any crypto.
- Real photo upload or storage.
- Push notifications.
- Offline support.

Hardcode all of it. A list in memory is fine.

## Notes

Colours, spacing and fonts are in [`../../../product/mockups/naadi.css`](../../../product/mockups/naadi.css)
if you want to match them. Do not spend long on this - the look and feel will change later.

Use whatever state management you like. It is a small app, `setState` is genuinely fine.
