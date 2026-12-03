# Flying Bison — three design directions

Not deployed. Open any file directly in a browser; all assets and fonts are local
(`assets/`, `fonts/`, `../images/`).

| File | Direction | Reference system |
|---|---|---|
| `concept-a-editorial.html` | Paper & Ink — editorial restraint | Stripe (light-at-scale display type, hairline rules, tabular data) |
| `concept-b-nightflight.html` | Night Flight — cinematic dark | SpaceX (full-bleed dark, uppercase tracked labels, no cards) |
| `concept-c-taproom.html` | Taproom — warm and photographic | Airbnb (soft cards, layered shadows, rounded, photo-led) |
| `concept-b2-flightboard.html` | Departure Board — technical dark | Airport timetable + Swiss grid: mono labels, hairline rules, status dots |
| `concept-b3-cellar.html` | Cellar — photographic dark | Film-poster: full-bleed photograph, type over image, minimal chrome |

All three keep: Oswald display + Inter body, navy `#0D1B2A`, gold `#C9A227`,
the white/navy logo lockup, real product cutouts, real photography, and the
verified beer facts (Buffalo Lager 4.8% / Rusty Chain 5.25% / Aviator Red 5.6% Jan–Apr
/ HefeBison 5.7% May–Aug / Blackbird Stout 5.6% Sep–Dec).

All three pass `verify_page.js` with 0 failures at 360 / 768 / 1280 / 1440
(landmarks, single h1, alt text, contrast, focus, tap targets, no overflow,
self-hosted fonts).

What changes between them is *voice*, not brand: A is quiet and typographic,
B is dramatic and nocturnal, C is hospitable and photographic.

## Share deck

`FlyingBison-Design-Directions.pdf` — 31 pages, A4 landscape, built from `deck.html` +
`deck/*.jpg` (full-page slices) with Chromium print-to-PDF. Rebuild: regenerate `deck.html` with the
slice tiles, then print with printBackground at 297x210mm.
