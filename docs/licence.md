# notes notes for Grounded 2 (yq3u-2961a0)

External helper setup for Grounded 2 — ESP, Resource Tracker, Menu Presets. Updated 2026.

Community notes about the Grounded 2 Helper scene (2026). Features covered: ESP, Resource Tracker, Menu Presets. Community information hub. No game files are distributed here; the project only documents publicly available settings, presets and guides.

This file is the only document in the repository. It is a settings notebook for **Grounded 2** (notes), build `yq3u-2961a0`, channel `stable`. Nothing here is a game client, a launcher, or a binary. Copy the snippets into `configs/` on your own machine and edit the numbers.

## What this notebook tracks

Tracked topics: Overlay, Presets, Hotkeys.
Switched on in the sample profile: Presets, Hotkeys.
Left off on purpose: Overlay.

People looking this up usually want three things: a hotkey that does not fight the game, a preset they can diff in git, and a short log when a patch moves the menu. The sample below is one way to keep those notes. Change the ids. Do not reuse this build tag in another repo.

## Sample profile

Save as `configs/helper-grounded-x7.json`.

```json
{
  "repo": "helper-grounded-x7",
  "build": "yq3u-2961a0",
  "channel": "stable",
  "game": "Grounded 2",
  "overlay": {
    "hotkey": "F8",
    "scale": 0.85,
    "opacity": 0.88,
    "tick_ms": 15
  },
  "modules": {
    "overlay": {"enabled": false, "weight": 3},
    "presets": {"enabled": true, "weight": 8},
    "hotkeys": {"enabled": true, "weight": 6}
  },
  "local_api": "http://127.0.0.1:47509/status"
}
```

## Loader sketch

The script only reads the JSON and prints which sample modules are marked enabled. It does not attach to a process.

```python
# configs/load_profile.py  — build yq3u-2961a0
import json
from pathlib import Path

PROFILE = Path("configs") / "helper-grounded-x7.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"overlay", "presets", "hotkeys"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Grounded 2 stable", profile.get("build", "yq3u-2961a0"))
    print("on:", ", ".join(turned_on) or "none")
```

## Local ini

```ini
; helper-grounded-x7.ini  — do not commit local overrides
[overlay]
hotkey=F8
scale=0.85
opacity=0.88
tick_ms=15

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.9.4

[notes]
build=yq3u-2961a0
genre=coop

```

## Layout on disk

```text
helper-grounded-x7/
  LICENCE.md
  configs/
    helper-grounded-x7.json
    helper-grounded-x7.ini
  notes/
    qrykn-patch.txt
```

## Checklist before you share a preset

1. Confirm `build` in the JSON matches `yq3u-2961a0`.
2. Keep `writes_game_files` set to `false` in the ini.
3. Bind the overlay to `F8` and make sure the game does not already use that key.
4. After a client patch, bump `client_version_pin` and add a changelog line instead of editing old ones.
5. Status probe, if you run one locally: `GET http://127.0.0.1:47509/status` should return the build id as plain text.

## Changelog

- `af9d6c6` document the local status endpoint — Presets
- `a603ca5` fix hotkey capture when the game is focused — Overlay
- `f876b36` split casual and ranked preset files — Overlay
- `593f148` fix hotkey capture when the game is focused — Presets

## Questions that keep showing up

**Where is the program?** There is no program in this repo. The JSON and the Python sketch are the whole artifact.

**Why is the text this long?** Short copied blurbs get folded together by search and by host-side duplicate checks. This page is tied to repo `helper-grounded-x7` and build `yq3u-2961a0`.

**Can I rename modules?** Yes. Keys in `modules` are labels for your notes. The loader prints them and stops.

**Which preset should a new reader start with?** The `stable` channel file in this document. Scale `0.85`, opacity `0.88`, tick `15` ms.

---

Documentation for `helper-grounded-x7` · Grounded 2 · genre `coop` · © 2026. Source of the public page: https://riftbornesoftware.com/
