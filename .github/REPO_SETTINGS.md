# Repository settings to paste into GitHub

**Name:** `Wisdom-Share-Cloud-TV-Aging-Mode-Solver`

**Description (About box):**
Fix a Wisdom Share / Cloud TV OS (CVTE, MT5862) smart TV stuck in Aging View / aging mode, with or without a physical power button. ADB recovery + factory reset guide.

**Website:** (leave empty or link to your release)

**Topics (20):**
```
tv-aging-mode aging-mode smart-tv android-tv adb adb-shell factory-menu cvte mediatek mt5862
wisdom-share cloud-tv troubleshooting tv-repair factory-reset burn-in-mode tv-stuck
no-power-button remote-control fix-guide
```

## Create it with the GitHub CLI

```bash
cd Wisdom-Share-Cloud-TV-Aging-Mode-Solver
git init && git add . && git commit -m "Initial release: aging mode solver"
gh repo create Wisdom-Share-Cloud-TV-Aging-Mode-Solver --public --source=. --push \
  --description "Fix a Wisdom Share / Cloud TV OS (CVTE, MT5862) smart TV stuck in Aging View / aging mode, with or without a physical power button. ADB recovery + factory reset guide."
gh repo edit --add-topic tv-aging-mode --add-topic aging-mode --add-topic smart-tv \
  --add-topic android-tv --add-topic adb --add-topic adb-shell --add-topic factory-menu \
  --add-topic cvte --add-topic mediatek --add-topic mt5862 --add-topic wisdom-share \
  --add-topic cloud-tv --add-topic troubleshooting --add-topic tv-repair \
  --add-topic factory-reset --add-topic burn-in-mode --add-topic tv-stuck \
  --add-topic no-power-button --add-topic remote-control --add-topic fix-guide
```

## Discoverability tips

- Pin a release (`v1.0.0`) with the zip attached.
- Enable Issues and Discussions so people can report which TVs it works on.
- Keep the symptom wording ("Aging View", "Escape Time", "red screen", "colours cycling") in the README, since that is what people search.

## Publish the interactive guide (GitHub Pages)

1. Push the repo, then open **Settings, Pages**.
2. Source: **Deploy from a branch**, branch `main`, folder `/docs`. Save.
3. After a minute the site is live at `https://adnanxmacro.github.io/Wisdom-Share-Cloud-TV-Aging-Mode-Solver/`.
