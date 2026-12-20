# Flutter Fitness Application: User Interface Design Specifications
**Version:** 1.0 (Production Blueprint)  
**Target Platform:** Flutter 3.x+ (iOS & Android)  
**Design Theme:** *Apex Athletic Dark* (High-Contrast Glassmorphic Performance Design)  
**Authoritative Architectural Companion to:** `DataModel_v4.md`, `FitnessGlossary_v4.md`, and UI Mockups (`barbend_powerbuilding_ui_final.jpg`, `active_workout_execution_ui.jpg`, `active_exercise_technique_screen.jpg`, `landscape_video_hud_mockup.jpg`).

---

## 1. Design Philosophy & Aesthetic Vision

The UI is engineered around **gym-floor realities**: harsh overhead fluorescent lighting, chalky/sweaty one-handed thumb interaction, background music streaming, and the psychological need for immediate tactile reinforcement (the "dopamine loop" of progress).

### Core Tenets:
1. **Apex Athletic Dark Aesthetics:** Deep charcoal slate backgrounds (`#0D1015`) reduce eye strain and OLED battery consumption, while high-contrast neon accents (Emerald Green `#10B981` and Electric Cyan `#06B6D4`) guide the lifter's eyes to actionable targets.
2. **Thumb-Driven Ergonomics:** 90% of actionable controls (set check-offs, rest timer adjustments, "+30s" buttons) reside in the lower two-thirds of the screen for effortless one-handed thumb reach.
3. **Glanceable Data Density:** Numerical parameters (reps, weight, rest seconds, cadence) utilize monospace tabular numerals with strict visual hierarchy—separating prescribed targets from previous-session performance.
4. **Zero-Latency Sensory Feedback:** Every critical state transition combines visual color morphing, custom animated painters, synchronized haptic pulses (`HapticFeedback`), and audio cues.

---

## 2. Color System & Design Tokens

The application strictly utilizes a semantic dark-theme color token architecture. Hardcoded color literals in widgets are prohibited; all colors must resolve via `Theme.of(context)` or custom `ThemeExtension`.

```text
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                               COLOR PALETTE MATRIX                                     │
├────────────────────┬───────────┬───────────────────────────────────────────────────────┤
│ TOKEN NAME         │ HEX CODE  │ SEMANTIC APPLICATION / CONTEXT                        │
├────────────────────┼───────────┼───────────────────────────────────────────────────────┤
│ Background Root    │ #0D1015   │ App scaffold, root canvas, dark status bar            │
│ Surface Primary    │ #161B22   │ Primary elevated cards (Exercise card, Phase card)     │
│ Surface Secondary  │ #090B0E   │ Inset surfaces (Table rows, text input fill, dark HUD)│
│ Surface Border     │ #21262D   │ Standard 1px card and container outlines              │
│ Surface Border Alt │ #30363D   │ Hover/focused border, table dividers                  │
├────────────────────┼───────────┼───────────────────────────────────────────────────────┤
│ Accent Emerald     │ #10B981   │ Completed sets, "Up Next" badges, primary CTA buttons │
│ Accent Neon Green  │ #22C55E   │ Active live pulses, active phase nodes, stopwatch ping│
│ Accent Cyan / Teal │ #06B6D4   │ Rest timer ring, coaching cue highlights, tempo text  │
│ Accent Indigo      │ #6366F1   │ Tier badges (Tier 1), Superset container brackets     │
│ Warning Amber      │ #F59E0B   │ Warm-up set badge ('W'), locked phase icons, alerts   │
│ Flame Orange       │ #F97316   │ AMRAP sets (🔥), high-effort failure indicators      │
│ Destructive Red    │ #EF4444   │ Form error warnings ("Avoid Knee Valgus"), cancel btn │
├────────────────────┼───────────┼───────────────────────────────────────────────────────┤
│ Text High-Emphasis │ #FFFFFF   │ Screen titles, exercise names, input values (100%)    │
│ Text Mid-Emphasis  │ #CBD5E1   │ Body copy, coaching cues, phase focus text (Slate 300)│
│ Text Muted         │ #64748B   │ Table headers, "PREV" labels, units (kg/reps) (S. 500)│
│ Text Disabled      │ #334155   │ Inactive set rows, uncompleted checkboxes (Slate 700) │
└────────────────────┴───────────┴───────────────────────────────────────────────────────┘
```

---

## 3. Typography System

The typography uses **SF Pro Display / SF Pro Text** on iOS and **Inter** on Android. All numerical readouts (loads, repetitions, stopwatches, countdowns) **must** use a monospace tabular font (`JetBrains Mono` or `Roboto Mono`) to eliminate horizontal jitter during live ticking.

```text
┌──────────────────┬──────────┬────────┬───────────┬─────────────────────────────────────┐
│ TEXT STYLE       │ SIZE(SP) │ WEIGHT │ TRACKING  │ TYPICAL USAGE                       │
├──────────────────┼──────────┼────────┼───────────┼─────────────────────────────────────┤
│ Display Large    │ 20–22    │ Bold   │ -0.5px    │ Program Macro Title ("BarBend 10W") │
│ Title Medium     │ 15–16    │ Bold   │ -0.2px    │ Screen Title, Active Workout Name   │
│ Card Heading     │ 13–14    │ Bold   │ 0.0px     │ Exercise Name ("Barbell Back Squat")│
│ Subhead Bold     │ 11–12    │ Semi   │ +0.2px    │ Phase Name, Superset Title          │
│ Body Regular     │ 11–12    │ 400    │ 0.0px     │ Coaching cues, summary paragraphs   │
│ Table Header     │ 9–10     │ 700    │ +0.8px    │ "SET", "PREV", "KG", "REPS", "✓"    │
│ Badge / Pill     │ 9–10     │ 700    │ +0.5px    │ "TIER 1", "UP NEXT", "ACTIVE", "W"  │
│ Mono Data Input  │ 12–13    │ 700    │ 0.0px     │ Load & Rep input fields             │
│ Mono Big Timer   │ 14–16    │ 700    │ 0.0px     │ Rest Timer countdown ("01:15")      │
│ Mono Session Time│ 11       │ 700    │ 0.0px     │ Live Workout Stopwatch ("24:18")    │
└──────────────────┴──────────┴────────┴───────────┴─────────────────────────────────────┘
```

---

## 4. Shapes, Geometry, Borders & Elevation

* **Screen Margin & Padding:** Base grid is `4px`. Outer horizontal page padding is standard `16px`. Card internal padding is `12px` to `14px`.
* **Corner Radii Hierarchy:**
  * Modals / Bottom Sheets: `24px` top corners.
  * Primary Elevated Cards (Exercise, Phase, Plan): `16px` border radius.
  * Secondary / Nested Containers (Set rows, input boxes): `8px` to `10px`.
  * Status Badges, Chips & Pills: `6px` to `8px` (or `999px` full pill).
  * Checkmark & Action Buttons: `8px` rounded square.
* **Border Styling:**
  * Standard Card: `1px solid #21262D`.
  * Highlighted / Active Set Row: `2px solid #10B981` (with subtle outer glow: `BoxShadow(color: Color(0x3310B981), blurRadius: 8, spreadRadius: 1)`).
  * Superset Container: `1.5px solid rgba(99, 102, 241, 0.4)` (Indigo accent).
  * Rest / Inactive Day Container: `1px dashed #30363D`.

---

## 5. Screen-by-Screen Component Specifications

### Screen 1: Program Detail & Multi-Phase Practice Screen

```text
┌────────────────────────────────────────────────────────┐
│ [←]              BarBend Powerbuilding             [⋮] │
├────────────────────────────────────────────────────────┤
│ HERO: Coach Jake Boly, CSCS • Intermediate • 10 Weeks   │
│ Overall Progress: [████████░░░░░░░░░░] Week 3 • 30%    │
├────────────────────────────────────────────────────────┤
│ PROGRAM PHASES ROADMAP (Interactive Stepper):          │
│ ┌──────────────────────────┐┌─────────────────────────┐│
│ │ [PHASE 1] Active  (•)    ││ [PHASE 2] Locked    [🔒]││
│ │ Hypertrophy & Work Cap.  ││ Strength Intensification││
│ │ Weeks 1–4                ││ Weeks 5–10              ││
│ └──────────────────────────┘└─────────────────────────┘│
├────────────────────────────────────────────────────────┤
│ DYNAMIC PHASE DETAIL CARD:                             │
│ Focus: Skeletal muscle hypertrophy & work capacity     │
│ ✔ Entry Gate: 12+ months lifting experience            │
│ 🏁 Exit Gate: Complete 4 weeks volume + deload wave    │
├────────────────────────────────────────────────────────┤
│ EMBEDDED TRAINING PLAN: 4-Day Powerbuilding Split      │
│ [ 4 Days/Wk ]   [ 50–75 Min ]   [ Target: RPE 7–9 ]   │
├────────────────────────────────────────────────────────┤
│ CURRENT WEEK WORKOUTS (Microcycle):                    │
│ [A] Squat & Lower Hypertrophy [Up Next]     [Start ►]  │
│ [B] Bench Press & Upper Power               Tomorrow   │
│ [R] Scheduled Rest & Mobility               Active Rec │
└────────────────────────────────────────────────────────┘
```

#### Detailed Specs:
1. **Macrocycle Progress Bar:** 
   * Height: `6px`. Radius: `999px`. 
   * Background: `#21262D`. Indicator: Gradient from `#10B981` to `#06B6D4`.
2. **Phase Stepper Selector:**
   * Grid layout: 2 equal-width columns (or horizontal scroll if >2 phases).
   * Active Card: `#161B22` background, `2px` solid `#10B981` border, pulsing green dot.
   * Locked Card: `50%` opacity, `#0D1015` background, `1px` solid `#21262D`, padlock icon (`Icons.lock`).
3. **Quality Gates Box:**
   * Inset background: `#090B0E`. Border: `1px solid rgba(255, 255, 255, 0.06)`.
   * Entry Gate icon: Emerald checkmark. Exit Gate icon: Amber checkered flag.
4. **Training Plan Metric Chips:**
   * 3-column horizontal grid. Background: `#090B0E`. Border: `1px solid #21262D`.
   * Top label: `9sp`, uppercase, `#64748B`. Value: `11sp`, bold, `#E2E8F0`.

---

### Screen 2: Active Workout Execution Screen (Fast-Logging View)

```text
┌────────────────────────────────────────────────────────┐
│ [↓] Workout A: Heavy Squat & Quads          [Finish]   │
│     (•) 24:18 Live • Set 5 of 18                       │
├────────────────────────────────────────────────────────┤
│ REST TIMER BANNER:                                     │
│ (⏱ 01:15 / 90s) Resting Between Sets    [+30s] [Skip]  │
├────────────────────────────────────────────────────────┤
│ [1] Barbell Back Squat                      (i)  [⋮]   │
│     Tier 1 • Squat Rack, Barbell • 3x5+                │
│     SET   PREV        KG         REPS        ✓         │
│     [W]   60kg x 5    [ 60.0 ]   [ 5  ]     [✓] Green  │
│     [1]   100kg x 5   [102.5 ]   [ 5  ]     [✓] Green  │
│     [2]   100kg x 5   [102.5*]   [ 5* ]     [✓] Active │
│     [3]🔥 100kg x 7   [102.5 ]   [ 5+ ]     [ ] Empty  │
│     + Add Set                                          │
├────────────────────────────────────────────────────────┤
│ SUPERSET A1 + A2 (Quad & Glute Hypertrophy)            │
│ A1: Leg Press (3x10-12)                                │
│ A2: Dumbbell Romanian Deadlift (3x10-12)               │
│ Rest 90s after A2                                      │
└────────────────────────────────────────────────────────┘
```

#### Detailed Specs:
1. **Header & Live Stopwatch:**
   * Pinned top bar. Live elapsed stopwatch: `#10B981`, bold monospace with pulsing dot.
   * "Finish" Button: `#10B981` background, `#0D1015` text, `8px` radius, padding: `horizontal 12px, vertical 6px`.
2. **Floating Rest Timer:**
   * Background: Gradient from `#042F2E` (Dark Teal) to `#0D1015`. Border bottom: `1px solid #14B8A6`.
   * Circular indicator: `32x32px` custom painter with glowing progress ring.
   * `+30s` button: `#161B22` fill, `#06B6D4` text, `1px solid rgba(6, 182, 212, 0.3)`.
3. **Set Table Row Architecture:**
   * 12-column grid: `SET (2 cols)` | `PREV (3 cols)` | `KG (3 cols)` | `REPS (2 cols)` | `CHECK (2 cols)`.
   * Height per row: `38px`. Margin vertical: `3px`.
   * **Active Set Row:** Highlighted with `#1C232D` background and `2px` solid `#10B981` border.
   * **Set Inputs:** `TextFormField` with centered monospace text, auto-select on focus, no borders inside box.
   * **Checkmark Button:** `28x28px`. Inactive: `#161B22` with gray border. Completed: `#10B981` solid with `#0D1015` check icon.

---

### Screen 3: Guided Exercise Technique & Video Execution Screen

```text
┌────────────────────────────────────────────────────────┐
│ [←] Exercise 1 of 6 • Tier 1                       [⋮] │
│     Barbell Back Squat                                 │
├────────────────────────────────────────────────────────┤
│ 16:9 EMBEDDED HD VIDEO PLAYER (Certified Avatar Coach) │
│ [▶] 0:14 / 0:38          [1.0x] [Loop] [🔊] [⛶ Max]    │
├────────────────────────────────────────────────────────┤
│ MOVEMENT PHASES:                                       │
│ [1. Setup (0:00)]* [2. Descent (0:08)] [3. Depth] [4. ]│
├────────────────────────────────────────────────────────┤
│ COACHING CUES & SAFETY:                                │
│ 🎯 Key Cues: Break at hips/knees, brace core (Valsalva)│
│ ⚠️ Common Error: Avoid Knee Valgus (caving inward)     │
├────────────────────────────────────────────────────────┤
│ ACTIVE SET LOGGER:                                     │
│ Set 1: 100kg x 5  [✓]                                  │
│ Set 2: [ 102.5 ]  [ 5 ]  [✓ Ready]                     │
│ Set 3: [ 102.5 ]  [ 5+ ] [ ]                           │
├────────────────────────────────────────────────────────┤
│ Next Up: Leg Press (A1)                     [Next Move→│
└────────────────────────────────────────────────────────┘
```

#### Detailed Specs:
1. **Video Player Container:**
   * Aspect Ratio: Exactly `16:9`. Radius: `0px` (flush top) or `16px` rounded inside card.
   * Looping enabled, muted by default (`volume: 0.0`) so trainee's background music continues uninterrupted.
2. **Phase Jump Chips:**
   * Horizontal scrollable bar directly beneath video.
   * Active chip: `#10B981` text, `#10B981` at `15%` opacity, `1px solid #10B981`.
   * Tapping jumps `videoPlayerController.seekTo(phaseTimestamp)`.
3. **Common Mistakes Alert Banner:**
   * Background: `rgba(245, 158, 11, 0.1)` (Amber tint). Border: `1px solid rgba(245, 158, 11, 0.3)`.
   * Warning icon: `⚠️`. Text: `10sp`, `#FBBF24`.

---

### Screen 4: Fullscreen Landscape Video with HUD Countdown Timer

```text
┌────────────────────────────────────────────────────────────────────────────┐
│ [✕] Barbell Back Squat                     (⏱ 01:15 / 90s) Rest Countdown  │
│     Set 2 of 3 • Target: 102.5kg x 5       [ +30s ]   [ Skip ]              │
│                                                                            │
│                     FULLSCREEN 1080p HD VIDEO DEMO                         │
│                                                                            │
│ (•) Tempo Metronome: 3-1-1-0                                               │
│     Phase: Descent (3s) • Midfoot balance  [ ✓ Complete Set 2 (102.5kg) ]  │
│ [▶] 0:18 ━━━━━━━━━━━━━━━━━━━●━━━━━━━━━━━━ 0:38    [1.0x] [🔊]              │
└────────────────────────────────────────────────────────────────────────────┘
```

#### Detailed Specs:
1. **Orientation & System UI:**
   * Forced Landscape: `DeviceOrientation.landscapeLeft / landscapeRight`.
   * Immersive Sticky: `SystemChrome.setEnabledSystemUIMode(SystemUIMode.immersiveSticky)`.
2. **HUD Architecture (Flutter `Stack`):**
   * All HUD cards use glassmorphism: `BackdropFilter(filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10))`, background `rgba(9, 11, 14, 0.8)`.
   * Border: `1px solid rgba(255, 255, 255, 0.08)`.
3. **On-Video Set Check-Off Action:**
   * Positioned bottom-right (`bottom: 20px, right: 20px`).
   * Primary gradient: `#10B981` to `#06B6D4`. Text: `#0D1015`, bold `12sp`.
   * Tapping logs set, resets rest timer to 90s, and fires `HapticFeedback.heavyImpact()`.

---

## 6. Sensory Feedback & Haptic Architecture

Tactile and auditory reinforcement are mandatory for gym fidelity:

```text
┌──────────────────────────┬───────────────────────────┬────────────────────────────────┐
│ USER ACTION / EVENT      │ HAPTIC FEEDBACK (FLUTTER) │ AUDIO / VISUAL FEEDBACK        │
├──────────────────────────┼───────────────────────────┼────────────────────────────────┤
│ Tap Set Checkmark (✓)    │ HapticFeedback.lightImpact│ Emerald checkmark morph + ping │
│ Countdown Timer Ticks    │ HapticFeedback.selection  │ Subtle rhythmic pulse (last 3s)│
│ Rest Interval Complete   │ HapticFeedback.heavyImpact│ High-pitch double audio chime  │
│ AMRAP / PR Achieved      │ Triple rapid vibration    │ Golden glow border animation   │
│ Warning / Form Alert Tap │ HapticFeedback.vibrate    │ Amber pulse animation          │
└──────────────────────────┴───────────────────────────┴────────────────────────────────┘
```

---

## 7. Responsive & Device Orientation Strategy

```text
┌───────────────────────────────────┬───────────────────────────────────┐
│ SCREEN / MODE                     │ ORIENTATION ENFORCEMENT           │
├───────────────────────────────────┼───────────────────────────────────┤
│ Active Workout Fast-Logging       │ Strictly LOCKED to Portrait Up    │
│ Program Overview & Phase Roadmap  │ Portrait Up                       │
│ Exercise Video Maximized (⛶)      │ Auto-Rotates to Landscape Full    │
│ Tablet / iPad Split Execution     │ Dual-Pane (Video Left, Table Right│
└───────────────────────────────────┴───────────────────────────────────┘
```

* **Why Portrait Lock for Fast Logging:** On-screen number pads consume 80% of vertical space in landscape. Trainees hold phones in one hand between sets.
* **Why Landscape for Video:** 16:9 avatar demonstrations require maximum horizontal resolution for joint-angle clarity.

---

## 8. Complete Implementation Code: Flutter Theme Definition

Below is the copy-paste ready Dart theme file defining all color tokens, typography, and card themes:

```dart
// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppColors {
  // Backgrounds & Surfaces
  static const Color background = Color(0xFF0D1015);
  static const Color surfaceCard = Color(0xFF161B22);
  static const Color surfaceInset = Color(0xFF090B0E);
  static const Color borderDefault = Color(0xFF21262D);
  static const Color borderActive = Color(0xFF30363D);

  // Brand Accents
  static const Color emeraldPrimary = Color(0xFF10B981);
  static const Color neonGreen = Color(0xFF22C55E);
  static const Color cyanAccent = Color(0xFF06B6D4);
  static const Color indigoAccent = Color(0xFF6366F1);
  static const Color amberWarning = Color(0xFFF59E0B);
  static const Color orangeFlame = Color(0xFFF97316);
  static const Color redError = Color(0xFFEF4444);

  // Text Shades
  static const Color textHighEmphasis = Color(0xFFFFFFFF);
  static const Color textMidEmphasis = Color(0xFFCBD5E1);
  static const Color textMuted = Color(0xFF64748B);
  static const Color textDisabled = Color(0xFF334155);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.emeraldPrimary,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.emeraldPrimary,
        secondary: AppColors.cyanAccent,
        surface: AppColors.surfaceCard,
        error: AppColors.redError,
        onPrimary: AppColors.background,
        onSurface: AppColors.textHighEmphasis,
      ),
      fontFamily: 'Inter',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: AppColors.textHighEmphasis,
        ),
        iconTheme: IconThemeData(color: AppColors.textMidEmphasis),
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      cardTheme: CardTheme(
        color: AppColors.surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.borderDefault, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceInset,
        contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.emeraldPrimary, width: 1.5),
        ),
      ),
    );
  }
}
```

---

## 9. Implementation Checklist for AI Agents & Developers

When implementing screens based on this specification:
1. [ ] **Orientation Handling:** Ensure all workout logger routes lock to portrait via `SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])`.
2. [ ] **Monospace Inputs:** Verify that all weights, reps, and timers use `fontFamily: 'RobotoMono'` or `'JetBrainsMono'` with `FontFeature.tabularFigures()`.
3. [ ] **Haptic Invocations:** Confirm that every set checkmark button calls `HapticFeedback.lightImpact()` on tap.
4. [ ] **Rest Timer Audio:** Integrate background-capable audio players for timer chimes so trainees are alerted when their phone is locked in their pocket.
5. [ ] **Video Looping & Muting:** Set `videoPlayerController.setVolume(0.0)` and `videoPlayerController.setLooping(true)` by default to prevent hijacking user music.
6. [ ] **Superset Brackets:** Wrap superset exercises in an enclosing container with `Border.all(color: AppColors.indigoAccent.withOpacity(0.4), width: 1.5)`.
7. [ ] **Offline-First Persistence:** Cache all active workout mutations immediately into local SQLite (via Drift) so no set is lost if the app process is terminated.
