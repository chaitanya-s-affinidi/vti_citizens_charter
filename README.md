# Naadi — the civic pulse of India

Make local governance performance **visible, measurable and consequential** — one ward at a time.

> 🔒 **Private repo.** Please don't make it public or share it outside the family — how this project is *framed* affects whether it survives. See `product/steering/horizons.md` §5.

## 1. See it first

Everything starts from **`index.html`** — pitch deck on the left, product mockups on the right.

> ⚠️ Clicking an `.html` file *on github.com* shows you the source code, not the page. GitHub never renders HTML from a repo. Use either option below instead.

**Option A — in your browser, nothing to install.** On the repo page: **`< > Code` → `Codespaces` → `Create codespace on develop`**. It boots, starts a web server automatically, and pops open the preview. The forwarded port is private — only you, as a collaborator, can reach it.

**Option B — on your machine.**

```bash
git clone https://github.com/csamprajan/naadi.git && cd naadi
open index.html          # macOS   (Linux: xdg-open · Windows: start)
```

Or serve it: `python3 -m http.server 8080` → <http://localhost:8080>

## 2. Then read, in this order

| # | File | Why |
|---|------|-----|
| 1 | `product/steering/vision.md` + `problem.md` | What this is — and what it deliberately is **not** |
| 2 | `product/steering/design/MLP.md` | What ships first, and the 8-week sequence |
| 3 | `product/steering/design/` | Feature set, flows, domain model, technical blocks |

## 3. Start coding

Branch `feature/<name>` off `develop`. Flow: `feature/*` → `develop` → `review` → `stable`. See [CONTRIBUTING.md](CONTRIBUTING.md).

**First task:** the two week-1 spikes in `MLP.md` — (a) Anon Aadhaar proving time on cheap Android hardware, (b) the offline-verification legal question. **Everything else is gated on those two answers**, so don't start building screens before they're settled.

Questions → Chaitanya.
