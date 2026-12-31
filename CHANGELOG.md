# Changelog

All milestone prompts and commits for **BREACHLY** are documented below (most recent first).

---

## Prompt 4 — Onboarding (`ff9c1b3`)

- **Date:** `2026-12-31 11:28:17 +0530`
- **Commit:** `feat(onboarding): add 4-slide BREACHLY onboarding with skip, next, and get started`
- **Diff Stat:** `6 files changed, 693 insertions(+), 7 deletions(-)`
- **Summary:**
  - Added 4-slide `OnboardingScreen` explaining BREACHLY's purpose and core features.
  - Wired working **Skip**, **Next**, **Back**, and **Get Started** buttons with animated indicators and smooth fade/slide navigation into the dashboard.
  - Added `hasSeenOnboarding` state, `/onboarding` route, and a **Replay onboarding tour** option in Settings.
  - Expanded widget tests covering splash → onboarding → dashboard navigation.

---

## Prompt 3 — Splash Screen (`b578833`)

- **Date:** `2026-12-31 11:20:09 +0530`
- **Commit:** `feat(splash): add animated BREACHLY splash screen with smooth transition`
- **Diff Stat:** `5 files changed, 458 insertions(+), 3 deletions(-)`
- **Summary:**
  - Created animated `SplashScreen` with the BREACHLY shield logo, pulsing light-blue halo ring, and tagline `"Protect your data. Know your rights."`.
  - Added animated loading bar, tap-to-skip support, and smooth `PageRouteBuilder` transition to the next screen.
  - Updated `AppConstants.appTagline` and initial route wiring (`AppRoutes.splash = '/'`, `AppRoutes.home = '/home'`).
  - Added widget tests for splash rendering, timed transition, and tap-to-skip.

---

## Prompt 2 — UI Design (`6b1ce8c`)

- **Date:** `2026-12-31 11:16:44 +0530`
- **Commit:** `feat(ui): apply navy, white, and light-blue cybersecurity design`
- **Diff Stat:** `22 files changed, 2065 insertions(+), 816 deletions(-)`
- **Summary:**
  - Applied a modern **navy blue, white, and light-blue** Material 3 design system across light and dark modes.
  - Added `Responsive` helper and adaptive navigation (`NavigationBar` on phones, `NavigationRail` on tablets/wide screens).
  - Upgraded `ScoreGaugeCard` (custom-painted light-blue ring on navy gradient), `BreachCard`, `RiskBadge`, `SectionHeader`, and all 5 screens.
  - Regenerated Android launcher icons (`assets/icon.png` + `mipmap-*`) and splash colors in the updated brand palette.
  - Added phone and tablet responsive widget tests.

---

## Prompt 1 — Project Creation (`8debc3a`)

- **Date:** `2026-12-31 11:11:01 +0530`
- **Commit:** `feat: scaffold BREACHLY Flutter Android app architecture`
- **Diff Stat:** `55 files changed, 2901 insertions(+), 1 deletion(-)`
- **Summary:**
  - Scaffolded the complete **BREACHLY** Flutter/Dart Android project (`com.breachly.app`, version `1.0.0+1`) with APK-ready Kotlin DSL Gradle configuration and signing template (`android/key.properties.example`).
  - Organized clean layered architecture under `lib/` (`core/`, `data/`, `presentation/`, `routes/`).
  - Implemented offline-first demo breach lookup, on-device password strength analyzer, security readiness score, history filtering, defense guide checklist, and settings.
  - Added unit tests for services and widget tests for the app shell.

---

## Initial Commit (`36e3bf5`)

- **Date:** `2026-12-31 10:52:20 +0530`
- **Commit:** `Initial commit`
- **Diff Stat:** `1 file changed, 1 insertion(+)`
