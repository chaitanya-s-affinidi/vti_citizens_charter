# Officials portal

Flutter Web. **Start this only after the citizen app screens are done.**

Two audiences share this site:

1. **Government officials** - a ward officer or engineer logs in, sees issues reported in
   their ward, and resolves them with a proof photo.
2. **Everyone else** - the public ward pages. No login. This is the part that does not exist
   today: anyone can see what was reported, what got fixed, and how long it took.

## Screens to build

| Order | Screen | Who | Mockup |
|---|---|---|---|
| 1 | Issue queue - oldest and most-confirmed first | Official | [`official-queue.html`](../../../product/mockups/official-queue.html) |
| 2 | Issue detail - acknowledge, assign, resolve with photo | Official | [`official-issue.html`](../../../product/mockups/official-issue.html) |
| 3 | Claim your profile | Official | [`official-claim.html`](../../../product/mockups/official-claim.html) |
| 4 | Ward page - the score, open issues, map | Public | [`public-ward.html`](../../../product/mockups/public-ward.html) |
| 5 | Official's public record | Public | [`public-servant.html`](../../../product/mockups/public-servant.html) |
| 6 | Single issue, full history | Public | [`public-issue.html`](../../../product/mockups/public-issue.html) |
| 7 | Verify a record | Public | [`public-ledger.html`](../../../product/mockups/public-ledger.html) |

Screen 7 is phase 2 material. Build the screen so it exists, wire nothing behind it.

## Getting started

```bash
cd engg/frontend/officials-web
flutter create . --platforms=web
flutter run -d chrome
```

## What "done" looks like for phase 1

- All 7 screens exist and you can navigate between them.
- Looks reasonable on a laptop screen. Mobile can wait.
- Marking an issue resolved moves it out of the queue.

## Out of scope

Same as the citizen app. No backend, no real auth, no crypto, no real uploads. Hardcode
everything.

## Note on sharing code

The two Flutter apps will want the same models (Issue, Ward, Official) and the same colours.
Do not build a shared package yet - copy and paste is fine for now. Pull it out into a shared
package once you actually feel the pain twice. Premature sharing is worse than duplication at
this size.
