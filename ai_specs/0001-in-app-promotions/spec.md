---
type: Spec
title: In-App Program Promotions Banner & Delivery
---

## Problem

Users exploring the Life System SuperApp need visibility into other transformation programs offered by VitaSpace that they have not yet enrolled in. Currently, there is no streamlined, non-intrusive mechanism to highlight relevant unowned programs directly within each dimension's daily dashboard without requiring users to browse the catalog manually.

## Proposed Outcome

Implement an in-app promotional banner displayed at the top of each dimension's Dashboard (Home screen). On app launch, the app pulls up to 2 active, unowned programs per dimension from Supabase and stores them locally for offline readiness. When a user opens a dimension's dashboard, the app randomly displays one of the cached programs for that dimension. Users can tap the banner to navigate directly to the program acquisition view or dismiss it with a close button. Users can also disable promotional banners entirely via a toggle in the Settings screen.

## User Stories

1. As a user viewing a dimension's Dashboard (e.g., Vita-Mental or Vita-Fitness), I want to see a clean promotional card highlighting an available program for that dimension so that I can discover new transformation opportunities.
2. As a user who frequently switches between dimensions, I want to see different relevant programs randomly chosen from cached candidates for that dimension so that the recommendations feel fresh.
3. As a user interested in a promoted program, I want to tap the banner card to open its detail and purchase page within "Acquire Programs or Modules" immediately.
4. As a user focused on my daily routine, I want to dismiss the banner via an "X" button so that it does not take up screen space during my current session.
5. As a user who owns all programs in a dimension or has no available promotions, I want the banner space to collapse completely so that no blank or broken card appears.
6. As a user who prefers not to see advertisements, I want a switch in the Settings screen to turn off promotional program banners so that no promotion requests are made and no banners are shown.
7. As an administrator, I want to define and activate promotional campaigns and program associations directly in Supabase without needing a dedicated custom admin web panel.

## Requirements

### 1. Delivery & Network Pull
1. On application launch, the app reads the user's promotion preference from local storage. [L9]
2. If promotions are disabled by the user (`promotions_enabled == false / 0`), the app must skip the network pull to Supabase and keep all promotion banners hidden. [L9]
3. If promotions are enabled, the app executes an HTTPS query via Supabase SDK to retrieve active promotional programs. [L1]
4. The query must request up to 2 active, unowned programs for each dimension. [L2]
5. Retrieved promotion metadata and asset references must be persisted to the local device storage for offline-first availability. [L1, L2]
6. If the device is offline at launch, the app uses previously cached promotions if available. [L1]

### 2. Dashboard Banner Presentation
1. The banner is positioned at the top of each dimension's Dashboard screen, immediately below the top app bar. [L4]
2. The banner height must be constrained to a standard card size between 120 and 140 dp. [L4]
3. The banner visual styling must comply with Phase 1 simple aesthetics: standard Material Card, plain text, dimension tag/badge, title, short description, and standard action buttons/icons without complex graphics or animations. [L5]
4. When the user opens or switches to a dimension's dashboard, the app must randomly select 1 of the 2 locally cached programs belonging specifically to that active dimension. [L3]
5. If zero unowned or active programs exist for the current dimension (or cache is empty), the banner must collapse completely to zero height. [L8]

### 3. User Interactions
1. Tapping anywhere on the promotional card (or its Call-to-Action button) navigates directly to that specific program's detail and purchase view within the "Acquire Programs or Modules" flow. [L6]
2. An "X" (close/dismiss) button located at the top-right of the card allows the user to dismiss the banner, hiding it for the active session. [L7]

### 4. Settings Configuration
1. The Settings screen must include a switch/toggle labeled to allow users to opt out of program promotions (e.g., "Receive program promotions / Recibir promociones de programas"). [L9]
2. Changing the switch immediately persists the preference locally (1 for enabled, 0 for disabled). [L9]
3. When toggled off (0), any currently displayed promotion banner must be immediately removed, and future app launches must not pull promotional data from Supabase. [L9]

### 5. Localization & Coding Standards
1. All user-visible strings (card badges, CTA button labels, dismiss tooltips, settings switch title and description) must be defined in `app_*.arb` files across all 6 supported languages: English, Spanish, Portuguese, French, Italian, and German. [L11]
2. No hard-coded strings are permitted in UI components; all text must use `AppLocalizations`. [L11]
3. Follow Feature-First Clean Architecture (UI / Domain / Data) with MVVM, dependency injection, and unidirectional data flow. [L11]

## Technical Decisions

1. **Supabase Schema & Configuration [L10]:**
   - Table `promotions` (or `program_promotions`): columns `id` (UUID), `program_id` (UUID referencing `programs`), `dimension_id` (Text/FK, e.g., 'mental', 'fitness'), `title_key` / localized fields, `description_key`, `image_url` (optional, Supabase Storage), `priority` (Int), `is_active` (Bool), `start_date` (Timestamp), `end_date` (Timestamp).
   - SQL policy or query filters against user-owned program IDs to ensure only unowned programs are returned.
   - Initial management performed directly in the Supabase Studio dashboard.

2. **Data & Repository Layer [L1, L2]:**
   - `PromotionsRepository`: provides `fetchPromotionsPerDimension(limitPerDimension: 2)` and local caching methods (`getCachedPromotions(dimension)`).
   - Local persistence via existing offline storage mechanism (e.g., SQLite / Hive / SharedPreferences depending on existing architecture).

3. **State Management & Presentation Layer [L3, L4, L8]:**
   - `PromotionBannerCubit` (or ViewModel) managing state: `Hidden`, `Loaded(PromotionItem)`, `Dismissed`.
   - On dimension switch or dashboard load, state selects a random item from the dimension's cached list.
   - Listens to dismissal events and settings toggle changes.

4. **Settings Storage [L9]:**
   - Preference key `promotions_enabled` stored in local preferences (defaults to `true` / `1`).

## Testing Strategy

1. **Unit Tests:**
   - `PromotionsRepositoryTest`: verify query parameters, filtering of owned programs, grouping by dimension with a limit of 2, and fallback to local cache when offline. [L1, L2]
   - `PromotionBannerCubitTest`: verify random selection of 1 program from cached candidates for the active dimension, collapse to hidden when 0 programs exist, session dismissal handling, and suppression when the settings toggle is disabled (0). [L3, L7, L8, L9]
2. **Widget Tests:**
   - `PromotionBannerWidgetTest`: verify banner renders below top app bar with height between 120–140 dp, displays localized text, renders "X" button, triggers navigation on tap, and collapses cleanly when state is hidden/dismissed. [L4, L5, L6, L7, L8]
   - `SettingsPromotionsSwitchTest`: verify toggling the switch updates local storage and notifies listeners. [L9]
3. **Static Analysis:**
   - Run `dart analyze` to ensure zero errors and zero warnings across new and modified code. [L11]

## Out of Scope

- A custom administrative web dashboard (management is conducted via Supabase Studio for this phase). [L10]
- Push notifications / WebSockets triggering ad displays. [L1]
- Complex banner animations, carousels, or rich video banners (reserved for future visual polish phases). [L5]
- Payment processing logic (handled by existing In-App Purchase / "Acquire Programs or Modules" flow). [L6]

