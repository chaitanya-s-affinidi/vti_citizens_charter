# Engineering

## What we are building

The Andhra Pradesh government already runs citizen grievances over WhatsApp. People message
a number when something is broken, a village or ward secretary picks it up, and the CM's
office watches the numbers. It works better than nothing, which is why it caught on.

But WhatsApp is a chat app. Messages scroll away. There is no public record of who reported
what, who fixed it, how long it took, or who ignored it for six months.

**Naadi replaces that setup with two proper things, and keeps a permanent public record of
every issue and every fix.**

| | What | Who uses it | Stack |
|---|---|---|---|
| 1 | **Citizen app** | Anyone. Report a pothole, track it, confirm it is actually fixed. | Flutter (mobile) |
| 2 | **Officials portal** | Ward officers and engineers. See the queue, resolve with a photo. Also hosts the public ward pages anyone can read. | Flutter Web |
| 3 | Backend API | Both of the above | Go |

## Where code goes

```
engg/
  frontend/
    citizen-app/       <- START HERE. The mobile app.
    officials-web/     <- The portal. After the citizen app.
  backend/             <- Go API. Phase 2, leave it alone for now.
```

Nothing is scaffolded. No `pubspec.yaml`, no `go.mod`, no starter code. You run
`flutter create` yourself and make the first commit. That is deliberate.

## Phase 1 - this is your whole job right now

**Build the screens. Nothing else.**

They are already designed. Open `../product/mockups/index.html` in a browser and click
through all 12. That is your spec - build what you see.

Fake everything behind them. Hardcode the issue list. Skip login entirely. Tap "submit" and
just push a fake issue onto a list in memory. It does not need a server, a database, or a
real photo upload. The goal is something you can hold in your hand and tap through.

Start with the citizen app. Get one screen working properly before starting the next.

## Phase 2 - later, ignore for now

Real identity (Aadhaar with zero-knowledge proofs so we never see who reported what), the
tamper-evident public record, the Go backend, real data. All of it is specced in
`../product/steering/design/` if you are curious, but do not start there. It will slow you
down and none of it matters until the screens exist.

## Reading

- `../product/mockups/index.html` - the 12 screens. This is the spec.
- `../index.html` - the pitch deck, if you want the why.
- `../GETTING-STARTED.md` - git and Flutter setup, if you are new to this.
