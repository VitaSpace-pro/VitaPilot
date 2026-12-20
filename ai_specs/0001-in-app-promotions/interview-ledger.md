---
type: Interview Ledger
parent: spec.md
---

## Records

### L1

Status: current

Question: What delivery model and communication protocol should be used to display promotions for VitaSpace transformation programs in the Life System app?

Answer: A pull model triggered when the app is launched, using standard HTTPS (via Supabase REST/SDK) with offline-first local caching.

Decision: App fetches promotional campaign data on launch over HTTPS from Supabase and persists it in local device cache for offline availability.

### L2

Status: current

Question: Should the app query promotions only for the current dimension or across all dimensions, and how many per dimension?

Answer: The app must query active, unowned programs across all dimensions, requesting 2 programs for each dimension.

Decision: The launch pull request queries Supabase for up to 2 active, unowned programs per dimension and stores them locally.

### L3

Status: current

Question: How should the app select which cached program to display when the user opens or switches dimensions?

Answer: When the user switches dimension (via the lateral menu) and opens that dimension's dashboard, the app should randomly show 1 of the 2 locally stored programs for that specific dimension.

Decision: On entering a dimension's dashboard, the UI randomly chooses 1 of the 2 cached programs belonging to that dimension.

### L4

Status: current

Question: Where in the UI should the advertisement banner be placed, and what should its dimensions be?

Answer: At the beginning of the Dashboard screen, just below the top app bar, with a standard Banner Card size (Height: 120–140 dp).

Decision: The promotional banner is positioned at the top of the Dashboard content scroll, directly under the top app bar, with height constrained to 120–140 dp and standard horizontal margins.

### L5

Status: current

Question: What visual style should the banner adhere to during Phase 1?

Answer: Following the Phase 1 aesthetic rule, it must be a standard Flutter Card with plain text, dimension indicator, simple button/icon, and no complex animations or heavy graphics.

Decision: The banner uses standard Material Card styling, plain typography, clear dimension label, and standard button/dismiss icon, conforming to Phase 1 constraints.

### L6

Status: current

Question: What action occurs when the user taps on the promotional banner?

Answer: The app navigates directly to that program's detail/purchase page inside the "Acquire Programs or Modules" flow.

Decision: Tapping the banner triggers navigation to the specific program within the program acquisition module.

### L7

Status: current

Question: Can the user dismiss or close the banner?

Answer: Yes, include an "X" button allowing the user to dismiss/close the banner.

Decision: The banner includes a dismiss ("X") action that hides the banner for the current session.

### L8

Status: current

Question: What should happen if there are zero available programs for a dimension (e.g., user owns all programs or cache is empty)?

Answer: If there are 0 available programs, do not show the banner.

Decision: When 0 unowned programs are available for the active dimension, the banner component completely collapses (0 height) without displaying empty placeholders.

### L9

Status: current

Question: Should users have an option to opt out of promotional banners?

Answer: Yes. Inside the Settings screen, add a switch to allow the user to disable receiving ads of new programs. When the app is launched, this configuration is checked: if disabled (0), the pull to Supabase is not requested and no banners are shown.

Decision: Settings screen includes a toggle switch for promotional programs. If turned off (value 0):
1. App suppresses the Supabase promotions pull at launch.
2. Banner is completely hidden across all dimension dashboards.

### L10

Status: current

Question: How will promotion campaigns be managed on the backend without an administrative web panel initially?

Answer: Configured and managed directly in Supabase Studio (database tables and storage bucket).

Decision: Supabase database tables will manage campaign definitions, program associations, active flags, and schedule dates; promotional media is hosted in Supabase Storage.

### L11

Status: current

Question: What localization requirements apply to the promotional banner and settings toggle?

Answer: Must comply with global project rules: no hardcoded strings, full localization support across 6 languages (EN, ES, PT, FR, IT, DE) via `AppLocalizations`.

Decision: All user-facing strings (card labels, CTA buttons, settings switch titles, descriptions) must be integrated into `app_*.arb` localization files for English, Spanish, Portuguese, French, Italian, and German.

