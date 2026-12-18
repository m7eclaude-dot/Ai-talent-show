# Arena — OpenCode skill landing page

Static GitHub Pages site for the `arena` OpenCode skill.

## What is Arena?

- 5 independent candidate subagents solve the same brief.
- 3 independent judges score every candidate `0.00` to `10.00` with two decimals (e.g. `4.64/10`).
- Highest mean score wins. Ties break by median, then minimum, then a fresh blind judge.
- Landing-page or design-choice tasks only: 3 researcher subagents find a big successful real-world reference online and supply a benchmark to the judges.

## Files

- `index.html` — self-contained landing page (no external assets, no build step)
- `README.md` — this file

## Skill files (outside this repo)

Installed in the local OpenCode config:

- `C:\Users\Ster\.config\opencode\skills\arena\SKILL.md`
- `C:\Users\Ster\.config\opencode\commands\arena.md` (slash command `/arena <task>`)
- `C:\Users\Ster\.config\opencode\agents\arena-worker.md`
- `C:\Users\Ster\.config\opencode\agents\arena-judge.md`
- `C:\Users\Ster\.config\opencode\agents\arena-researcher.md`

## Publish as GitHub Pages

1. Create a GitHub repo named `<user>.github.io` or any repo name, e.g. `opencode-talent-show`.
2. Push this folder:

```bash
git add index.html README.md
git commit -m "docs: add Arena skill landing page"
git remote add origin https://github.com/<user>/<repo>.git
git push -u origin main
```

3. In the repo: **Settings → Pages → Source: Deploy from a branch → Branch: `main`, folder `/ (root)` → Save**.
4. Page goes live at `https://<user>.github.io/<repo>/`.

No `gh` CLI installed on this machine, so repo creation and push are manual.
