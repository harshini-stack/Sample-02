# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [3e04a6d] - 2026-12-29 20:46:48 IST

- **Progression**: `8c2ad52` --> `19ea6bb` --> `3e04a6d`
- **Old Commit Hash**: `8c2ad52` (changelog commit: `19ea6bb`)
- **New Commit Hash**: `3e04a6d`
- **Timestamp (IST)**: `2026-12-29 20:46:48 IST`
- **Commit Message**: `feat(categories): add four maintenance categories with images`

### Progression Summary
Added four featured maintenance categories (Wiper Blades, Coolant, Vehicle Bulbs, Battery Maintenance) with generated automotive images in assets/images/. Added CareCategory model, CategoryGrid, CategoryDetailScreen, and matching DIY guides in diy_guides.json and default_guides.dart. Verified with flutter analyze (0 errors, 0 warnings) and 5/5 passing tests.

### Keylogger Report
No keylogger log file is currently available in setup/keylogger/Windows/logs/. No keylogger activity could be compared with this checkpoint. The keylogger remains source-only and is not being reported as running or logging.

---

## [8c2ad52] - 2026-12-29 20:39:35 IST

- **Progression**: `2aab3a8` --> `103aaae` --> `8c2ad52`
- **Old Commit Hash**: `2aab3a8` (changelog commit: `103aaae`)
- **New Commit Hash**: `8c2ad52`
- **Timestamp (IST)**: `2026-12-29 20:39:35 IST`
- **Commit Message**: `feat(ui): add 6-tab navigation and Home dashboard sections`

### Progression Summary
Connected 6-tab navigation (Home, Guides, Videos, AR Model, Safety, Tracker) with new Videos, AR Model, Safety, and Tracker screens. Upgraded DashboardScreen with a welcome banner, live search, 6 feature shortcuts, featured maintenance guides, and horizontal video previews. Verified with flutter analyze (0 errors, 0 warnings) and 5/5 passing tests.

### Keylogger Report
No keylogger log file is currently available in setup/keylogger/Windows/logs/. No keylogger activity could be compared with this checkpoint. The keylogger remains source-only and is not being reported as running or logging.

---

## [2aab3a8] - 2026-12-29 20:25:29 IST

- **Progression**: `3a2ca6c` --> `2aab3a8`
- **Old Commit Hash**: `3a2ca6c`
- **New Commit Hash**: `2aab3a8`
- **Timestamp (IST)**: `2026-12-29 20:25:29 IST`
- **Commit Message**: `feat(ui): organize CarCareDIY layers and add automotive UI`

### Progression Summary
Organized CarCareDIY with bundled JSON guide assets, GuideService, and extracted reusable widgets. Implemented a dark navy, blue, white, and orange Material 3 automotive theme with consistent typography, custom vector car illustration, category icons, and responsive NavigationBar/NavigationRail layouts. Verified with flutter analyze (0 errors, 0 warnings) and 5/5 passing tests.

### Keylogger Report
No keylogger log file is currently available in setup/keylogger/Windows/logs/. No keylogger activity could be compared with this checkpoint. The keylogger remains source-only and is not being reported as running or logging.

---

## [b1d40e1] - 2026-12-29 13:59:02 IST

- **Progression**: `66c7859` --> `d0e0a08` --> `b1d40e1`
- **Old Commit Hash**: `66c7859` (changelog commit: `d0e0a08`)
- **New Commit Hash**: `b1d40e1`
- **Timestamp (IST)**: `2026-12-29 13:59:02 IST`
- **Commit Message**: `feat: build CarCareDIY offline-first Flutter app`

### Progression Summary
Updated IMPLEMENTATION_PLAN.md for CarCareDIY and scaffolded the Flutter project in Source-Code/ with shared_preferences. Implemented Material 3 light/dark themes, vehicle and maintenance models, offline JSON persistence, and 5 built-in DIY guides. Built Dashboard, Service Log, DIY Guides, Garage, and Settings screens with 4 passing unit and widget tests.

### Keylogger Report
No keylogger log file is currently available in setup/keylogger/Windows/logs/. No keylogger activity could be compared with this checkpoint. The keylogger remains source-only and is not being reported as running or logging.

---

## [66c7859] - 2026-12-29 12:09:10 IST

- **Progression**: `050b375` --> `66c7859`
- **Old Commit Hash**: `050b375`
- **New Commit Hash**: `66c7859`
- **Timestamp (IST)**: `2026-12-29 12:09:10 IST`
- **Commit Message**: `docs: add RainWater Calculator implementation plan`

### Progression Summary
Defined the RainWater Calculator goal, screens, navigation, and offline persistence model.
Added milestones for the app shell, calculator, history, dashboard, guide, settings, and verification.
Recorded the target six screenshots and identified Flutter SDK and Android toolchain as setup risks.

### Keylogger Report
No keylogger log file is currently available in setup/keylogger/Windows/logs/.
No keylogger activity could be compared with this documentation-only checkpoint.
The keylogger remains source-only and is not being reported as running or logging.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
