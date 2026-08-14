# Contributing

> First time using git or GitHub? Read **[GETTING-STARTED.md](GETTING-STARTED.md)** instead — it covers account setup, cloning, and what to do when things go wrong. Come back here once you're pushing branches.

## Branches

| Branch | What it means |
|---|---|
| `develop` | **Default.** Day-to-day work lands here. Branch off this. |
| `review` | Integration + review. Things that look done. |
| `stable` | Known-good. Only tested, reviewed work reaches here. |

Never commit directly to `review` or `stable`.

## The loop

```bash
git checkout develop && git pull
git checkout -b feature/zk-onboarding      # feature/<short-name>
# ... work, commit ...
git push -u origin feature/zk-onboarding
gh pr create --base develop                # or open the PR on github.com
```

Then, when a batch of work is ready: `develop` → PR → `review` → test → PR → `stable`.

**Branch names:** `feature/<name>` for new work, `fix/<name>` for bugs, `spike/<name>` for throwaway investigation (the two week-1 spikes in `MLP.md` are exactly this — a spike is allowed to be ugly, it exists to answer a question, and it gets deleted afterwards).

## Commits

Present tense, one logical change each: `add ZK proof worker`, `fix ward score rounding`. If a commit needs "and" in the message, it's probably two commits.

## Before you open a PR

- Does it still open correctly from a plain `file://` clone? (No build step exists yet — don't add one without asking.)
- Are the mockups still self-contained — no CDN links, no external fonts, no `fetch()` to anything? That's a hard rule, not a preference: `product/steering/design/TECH-BLOCKS.md` §6 explains why this project doesn't leak requests to third parties.
- If you changed a design decision, update the doc in `product/steering/design/` in the same PR. Docs drifting from reality is how this project stops being useful.

## Where things live

```
pitch/                       the 10-slide deck (single self-contained HTML file)
product/mockups/             the 13 product screens + shared naadi.css
product/steering/design/     the build spec — read MLP.md first
product/steering/            strategy, architecture, protection model, open questions
product/steering/research/   the sourced research the strategy rests on
```

## One norm worth knowing

This project writes things down **honestly** — including the parts that don't work. The research docs contain visible self-corrections, and the design docs state their own unresolved risks rather than hiding them. If you find something that breaks an assumption, say so in the doc rather than quietly working around it. That's the house style, and it's load-bearing.
