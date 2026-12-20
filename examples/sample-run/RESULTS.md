# RESULTS — Ai-talent-show run 20261219-172030-7c31

- Task: `/ai-talent-show remake github page of mine with a working website too`
- Target: the project GitHub Pages landing page
- Mode: `REFERENCE_RESEARCH: true` (landing-page remake)
- Benchmark: Linear (https://linear.app), 3 independent researcher digests; judges compared criteria, not style
- Note: this run was made under the earlier name (Arena). Names below use the current brand; scores and findings are unchanged.

## Score table (sorted)

| Rank | Candidate | J1 | J2 | J3 | Mean | Median | Min | Spread |
|---|---|---|---|---|---|---|---|---|
| 1 | candidate-1 | 9.46 | 9.13 | 9.20 | **9.26** | 9.20 | 9.13 | 0.33 |
| 2 | candidate-2 | 9.48 | 9.06 | 9.15 | 9.23 | 9.15 | 9.06 | 0.42 |
| 3 | candidate-5 | 9.47 | 8.91 | 9.10 | 9.16 | 9.10 | 8.91 | 0.56 |
| 4 | candidate-3 | 9.56 | 8.87 | 8.89 | 9.11 | 8.89 | 8.87 | 0.69 |
| 5 | candidate-4 | 8.93 | 8.33 | 8.35 | 8.54 | 8.35 | 8.33 | 0.60 |

Winner: **candidate-1** at 9.26/10 (tie-break not needed).

## Winner rationale

Judges agreed candidate-1 has byte-exact install commands, zero console errors,
no overflow at 360/768/1440, working tabs/copy/FAQ/mobile nav with Escape and
resize handling, exclusive FAQ, skip link, roving tabindex, reduced-motion
support, and graceful no-JS (both OS commands visible, copy buttons hidden).
It kept a distinctive print-editorial identity while meeting Linear's standard
of restraint and product-led proof. Its weakest judge (J2) still ranked it first.

## Losers, one line each

- candidate-2 (9.23): strongest display hierarchy and details-based no-JS nav, but no-JS leaves inert copy buttons visible.
- candidate-5 (9.16): most restrained one-accent system, honest illustrative scorecard; FAQ allows several open at once.
- candidate-3 (9.11): interactive rubric calculator is genuine product-led evidence, but a `.ledger` margin override breaks the page grid alignment.
- candidate-4 (8.54): strong bento identity, but mobile nav toggle is `display:none` (keyboard/AT cannot open it), coral contrast 4.42:1, copy failure path does not select text, and the hero "Official scorecard / Run 7c31" reads as real.

## Judge agreement

Max spread 0.69 (candidate-3), well under the 2.00 flag threshold. Judges agreed
on the full order except J1 placed candidate-3 first on evidence strength; J2
and J3 both ranked candidate-1 first. Race between #1 and #2 is close:
mean gap 0.03, flagged.

## Delivered artifact

- Winner source: `.ai-talent-show/20261219-172030-7c31/candidate-1/index.html`
- Delivered to: `index.html` (repo root), pushed to `main`
- Inspect: open `index.html` directly, or https://m7eclaude-dot.github.io/Ai-talent-show/
