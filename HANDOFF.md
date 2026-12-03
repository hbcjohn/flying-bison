# Flying Bison — project handoff

Written 2026-12-03 for whoever picks this up next. Everything below was verified against the
filesystem, git, and the live site at the time of writing — not recalled from memory.

## What this is

The Flying Bison Brewing Company site (Buffalo, NY): a static HTML site on Cloudflare Pages.

| | |
|---|---|
| Local source | `/home/walt/.openclaw/workspace/projects/flying-bison-v2` |
| Live site | https://flyingbisonbrewing.com (Pages custom domain; `www` too) |
| Pages project | `flying-bison`, production branch `main` |
| Deploy | `npx wrangler pages deploy . --project-name=flying-bison --commit-dirty=true` |
| Credentials | `~/.openclaw/workspace/.credentials/cloudflare.json` |
| Stack | Plain HTML/CSS/JS, self-hosted Oswald + Inter, no build step |

Credential file field names are `cloudflare_global_api_key` and `email` — not `api_key`.
Export them as `CLOUDFLARE_API_KEY` / `CLOUDFLARE_EMAIL` for wrangler.

## Live now

Six linked pages, all 200:

`index.html` (home) · `about.html` · `products.html` · `merch.html` · `contact.html` · `branding.html`

Recent shipped work:

- **Merch** page — Flying Bison hoodie ($60) and Carhartt beanie ($30), product photos
  downloaded locally (no hotlinking to Hamburg's Shopify CDN), checkout links out to the
  Hamburg Brewing collection.
- **Branding** page — media kit download, dated "Updated October 2026".
- **Header** — official white logo replaces the FLYING BISON text lockup, links home.
- **Products** — seasonal programme section: Aviator Red plus the full 2027 release calendar
  (label contrast fixed to 4.83:1); Aviator Red art replaced with 2027 packaging and now floats
  on the page background as a transparent WebP instead of sitting in a white card.
- **Mobile** — hamburger menu added; before that, every nav link was unreachable on a phone.

Contact form posts through FormSubmit to `ashlei@hamburgbrewing.com`, CC `john@hamburgbrewing.com`.

## The open thread: five homepage design directions

`concepts/` holds five complete homepage concepts from 2026-12-03. **None of them replaces the
live homepage** — production still shows the original design. All five share the brand facts and
assets and differ only in voice.

| # | File | Direction | Mechanism |
|---|---|---|---|
| 01 | `concept-a-editorial.html` | Paper & Ink | type + hairline rules, seasonal programme as a data table |
| 02 | `concept-b-nightflight.html` | Night Flight | near-black canvas, numbered chapters, radial glow |
| 03 | `concept-b2-flightboard.html` | Departure Board | mono labels, 12-col hairline grid, status board |
| 04 | `concept-b3-cellar.html` | Cellar | full-bleed photograph, type over image, almost no chrome |
| 05 | `concept-c-taproom.html` | Taproom | cream ground, rounded cards, layered shadow, people |

Non-negotiable across all five: Oswald display + Inter body, navy `#0D1B2A`, gold `#C9A227`,
white/navy logo lockup, real product cutouts, real photography, and the verified beer facts
(Buffalo Lager 4.8% / Rusty Chain 5.25% / Aviator Red 5.6% Jan–Apr / HefeBison 5.7% May–Aug /
Blackbird Stout 5.6% Sep–Dec).

**Share deck:** `concepts/FlyingBison-Design-Directions.pdf` — 31 pages, A4 landscape, 4.75 MB.
Built from `concepts/deck.html` + `concepts/deck/*.jpg` (real 1920px renders sliced to A4
proportions) via Chromium print-to-PDF with `printBackground` at 297×210mm.

`concepts/fonts/` and `concepts/assets/` are local, so the concepts open with no network.

Honest caveats, carried in the deck itself: **Cellar needs 10–15 photos and the library has about
four**; Night Flight goes thin without imagery; Departure Board can read cold to a walk-in
customer; Taproom drifts generic if the photography stays weak.

### The concepts are publicly reachable

They are not *linked* from the live site, but the whole directory is inside the deploy root, so
they are published:

- `https://flyingbisonbrewing.com/concepts/concept-a-editorial.html` (and the other four)
- `https://flyingbisonbrewing.com/concepts/FlyingBison-Design-Directions.pdf`

Unlisted rather than private. If that matters — an unfinished redesign sitting on a client's
production domain — either move `concepts/` out of the deploy root and deploy from a subdir, or
accept it as the share link. Decide before pointing search engines or press at the domain.

## Version control

- `main` is level with `origin/main` at `8a117bc`. Tree is clean; nothing unpushed.
- `8a117bc` removed `images.zip` (0 bytes) and `site.zip` (1 MB stale release) from the deploy
  directory — they were being uploaded to Pages on every deploy.
- History is linear now; the old divergence with GitHub is resolved.
- Deploy credentials work (verified by a real deploy, see below).

## Deploy performed 2026-12-03

Deployment `58c60b4d` → https://58c60b4d.flying-bison.pages.dev, promoted to production
(canonical deployment, branch `main`, 86 files). This is what pushed the zip removal out to the
live site; the HTML content is byte-identical to what was already serving.

Verified after deploy: `/`, `/about`, `/products`, `/merch`, `/contact`, `/branding` all 200 at
the same byte sizes as before.

**One caveat:** Cloudflare's edge cache had the old `site.zip` stored with `s-maxage=604800`
(7 days) from the previous deployment. It was purged twice (per-URL, then `purge_everything`),
and `/site.zip` now resolves to the site's HTML fallback on most POPs, but a few edge locations
were still handing out the stale 1 MB zip immediately after. It is gone from the deployment
itself — the copies are cache only, and they age out. If it still serves a zip tomorrow,
purge the zone cache again.

## Loose ends

- `homecoming.html` is deployed but linked from nowhere (the Homecoming section came off the
  homepage in July). Either restore a nav entry or delete the page.
- Legacy `*.v2.html` files (`index`, `about`, `products`, `contact`, `homecoming`) are April
  drafts, still deployed and publicly reachable, linked from nothing. Safe to delete.
- `concepts/README.md` used to claim the concepts pass `verify_page.js`; that script was never
  committed (it lived in a scratch dir and was pruned). The claim has been corrected — if you
  want the check back, it needs rewriting.

## Next step

Pick a direction (or a hybrid), then build it out across all six pages: home, about, products,
merch, contact, branding. Until then the live site stays as it is.
