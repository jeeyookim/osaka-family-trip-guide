# Osaka Family Trip Guide

Interactive, mobile-first guide for the family trip to Osaka (Jan 3–6, 2027), hosted free on GitHub Pages.

- **Live site:** https://jeeyookim.github.io/osaka-family-trip-guide/
- **Repository:** https://github.com/jeeyookim/osaka-family-trip-guide

## Why updates are effortless

`index.html` is kept as an untouched, verbatim copy of the single-file HTML exported from Claude. There is no build step, framework, or backend to maintain—swapping in a newer export and pushing immediately republishes the site.

## How to update after Claude edits the guide

### Option 1: One-command update (CLI)

1. Export/download the updated artifact from Claude to `~/Downloads/Osaka family trip guide.html` (or save it anywhere).
2. Run:

```bash
cd /Users/jeeyookim/dev/osaka-family-trip-guide
./update.sh
```

Or pass a custom file path and optional commit message:

```bash
./update.sh "/path/to/updated-guide.html" "Update Day 4 dinner options"
```

### Option 2: No-terminal update (GitHub web UI)

1. Open this repository on GitHub and click **`Add file` → `Upload files`**.
2. Rename the new HTML export to `index.html` and drop it onto the page.
3. Click **`Commit changes`** to the `main` branch.

GitHub Pages automatically rebuilds and updates the live link within a minute or two.

## Hosting details

- Hosted 100% free on GitHub Pages from the `main` branch root (`/`).
- `.nojekyll` tells GitHub Pages to serve `index.html` directly without Jekyll processing.
- User selections (route picks, meal choices, checklist ticks, and language preference) are stored locally in each visitor's browser via `localStorage`.
