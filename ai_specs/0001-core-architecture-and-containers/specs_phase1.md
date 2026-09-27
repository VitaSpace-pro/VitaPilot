# Spec: Vita-Pilot SuperApp Core Architecture & Containers (Phase 1)

## 1. Overview
Vita-Pilot is a SuperApp designed for human transformation. It acts as a shell that dynamically loads personalized content for various dimensions of a user's life (Health, Fitness, Mindset, etc.). This specification outlines the core structure, the general screen containers, and the specific modules for the Vita-Mental and Vita-Fitness sub-apps.

**Excluded from this spec:** Onboarding, Sign Up, and Login flows.

## 2. Phase 1 Constraints & Rules
> [!IMPORTANT]
> **Aesthetic Rule for Phase 1:** During Phase 1, all screens and containers will be created with very simple aesthetics. The UI will strictly use simple icons, basic buttons, standard cards, and plain text. No complex graphic UI, animations, or advanced styling will be implemented in this phase. Aesthetics and visual polishing are explicitly reserved for a future phase.

- **Technology Stack:** Flutter (Dart) for Android and iOS, with Supabase as the backend.
- **Architecture & Rules:** The application MUST strictly adhere to the Clean Architecture and MVVM layered model rules defined in `C:\Users\difgo\.gemini\config\plugins\flutter-ai-rules\rules\flutter_app_architecture.md`. These rules dictate the separation of UI, Domain, and Data layers, unidirectional data flow, and dependency injection.
- **Offline Capability:** Once custom content is downloaded, the core execution of functionalities must work offline (except for making In-App Purchases).
- **Personalized Content Payload:** During Onboarding, the personalized content will be sent to the mobile app. The structure of the data payload sent must always be the same and explicitly predefined. However, defining this specific structure is deferred to a future phase when the detailed specifications for the Onboarding process are created.

## 3. General Structure & Hierarchy
The data and structural hierarchy of the SuperApp is defined as follows:

1. **Dimensions (Sub-Apps):** High-level domains of transformation (e.g., Mentalidad, Ejercicios, Salud, Nutrición).
2. **Categories:** Sub-classifications within a dimension (e.g., in Vita-Mental: Ser, Sentir, Pensar).
3. **Transformation Programs:** The actual product sold to the user.
   - **Permanent Programs (ImprovProgram):** Have an objective, a plan composed of repetitive habits, one-time activities, and metrics/self-evaluations for tracking.
   - **Temporal Programs (ImprovPath):** Project-like plans with a start and end date, a main objective, partial goals, repetitive habits, one-time activities, metrics, and self-evaluations.
4. **Habits & Activities:** Granular actions the user must take. These are mapped to the program's level (Level 1: Beginner, up to Level 5: God).

## 4. Core Navigation Layout
Because Vita-Pilot is a SuperApp containing multiple sub-apps, navigation is split into two main axes:

- **Lateral Menu (Sidebar):** Used to switch between the active Dimension/Sub-App (e.g., switching from Vita-Mental to Vita-Fitness). Selecting a dimension here changes the context of the entire app. **Settings** (Profile, language, theme, notifications, etc.) is also accessed from this lateral menu, rather than being a module inside the sub-apps.
- **Bottom Navigation Bar:** Changes dynamically based on the Dimension selected in the lateral menu. It provides access to the general modules of that specific Sub-App (e.g., Dashboard, Teachings, Practices, Progress).

## 5. General Modules (Shared across Sub-Apps)
Most Sub-Apps will share these baseline modules/screens:
1. **Dashboard (Home):** Daily view, active programs, upcoming activities, and achievements.
2. **Teachings:** Micro-educational content (videos, audios, podcasts, images, text).
3. **Practices & Evaluations:** Interfaces to execute teachings, register actions, and evaluate learnings.
4. **Analysis & Progress:** Visualizations of consistency, metric tracking, and progress charts.
5. **Rewards:** System for celebrating achievements.
6. **Social & Support:** Social sharing, Virtual Coach Chat, and Professional Chat.

## 6. Vita-Mental Sub-App
**Purpose:** Guide the user to improve aspects of their integral human development and personality.

- **Categories:** Ser, Sentir, Estar, Pensar, Conocer, Saber, Hacer, Saber hacer, Creer, Valorar, Necesitar, Decidir, Desear, Querer.
- **Specific Modules & Containers:**
  - **Home (Dashboard):** Daily activities/habits timeline, active programs list, and progress summaries. When the user touches over a habit or activity, it should be possible to set a reminder for it.
  - **Teachings Container:**
    - Carousel-style motivational cards (same background, text overlaid).
    - Category cards (visible only for active programs) that open a list of mini-videos.
  - **Practices Container:**
    - Quizzes for behavior and feeling self-evaluations.
    - Mood-tracker & Stress-tracker logs.
    - Interactive guides for calmness, breathing, reframing, and self-analysis (guided questions).
  - **Progress Container:**
    - Consistency charts.
    - Mood history graphs.
    - Auto-analysis and behavior improvement charts.

## 7. Vita-Fitness Sub-App
**Purpose:** Guide the user through physical training and exercise objectives.

- **Specific Modules & Containers:**
  - **Home (Dashboard):** Daily activities/habits timeline, active programs list, and progress summaries. When the user touches over a habit or activity, it should be possible to set a reminder for it.
  - **Practice Container:**
    - Exercise Cards that drill down into recommended series and repetitions.
    - Exercise Execution Screen: Video player, series counter, repetition counter, and countdown timer.
    - Activity Logging: Record completed series/reps, total time, and calculated calories burned (grants 10 points per activity).
    - Built-in Running tracker.
    - Daily Calorie counter and Hydration logger.
  - **Progress Container:**
    - Metrics visualization for exercises completed, consistency, calories (burned/consumed), hydration, and running stats.


## 8. More details for the SuperApp Vita-Pilot:

### 8.1. **Localization**
The SuperApp and all its sub-apps and modules must be available in at least the following six languages: English, Spanish, Portuguese, French, Italian, and German. All localization strings must be available within the SuperApp and all sub-apps, even if specific user content has not yet been received.


### 8.2. **Lateral Menu**
At the botton, after the horizontal divider, add an option to see notifications that will be sent from a server. In this phase onlycreate the screen with title "Notifications" with a message "Coming Soon".

At the botton, after the horizontal divider, add an icon with name "Adquire Programs or Modules", which function is to let users to make in-app purchase of new programs or new modules; when the user touches over that icon, a new window should appear to show the available programs or modules for purchase. In this phase onlycreate the screen with title "New Programs and Modules" with a message "Coming Soon".

The order of the options below the horizontal divider should be:
Notifications, settings, Adquire Programs or Modules

When the user swipe from left to right should open the lateral menu.

When the user taps the Settings icon, the following options should appear:
•	Switch between dark mode and light mode.
•	Option to change the language:
•	Edit profile: first name, last name, gender, age, weight, height, password change (changing the email address should not be allowed); city, and change of distance and temperature units.
•	Include Privacy Policy.
•	Include Disclaimers and Terms of Use.
•	Submit suggestions –> A form should appear with 3 questions and 3 text input fields for responses.


### 8.3. **aditional modules**

From the SuperApp Vita-Pilot, using the "Acquire Programs or Modules" option in the lateral menu, users can purchase and activate additional modules to track progress on habits, activities or excercises related to their specific goals; The additional tracking modules are all related to make measures that help to determine if a main goal of an improvement program has been achieved; In order to implement this feature, a data structure is required to identify whether each tracking module has been purchased, its activation status, and the improvement program to which it belongs.


### 9. Summary about the features already built until Sept 14th: **
This is a context on the Super App we are building together:

Vita-Pilot is a comprehensive, multi-dimensional self-improvement and wellbeing Super App.

We are currently building it with a highly modular, scalable architecture in Flutter (with a future Supabase backend) to seamlessly house its distinct sub-applications or "Dimensions":

🧠 Vita-Mental: Focused on mindset, psychology, and mental health. It includes features for daily teachings (quotes, mindfulness videos, cognitive exercises), tracking practices like morning meditation, and monitoring mental progress (like mood/stress logs and anxiety check-ins).
🏃‍♂️ Vita-Fitness: Focused on physical health, exercise, and training. It handles active improvement paths (like "30 Days to 5K"), physical practices, and visualizes fitness progress and workout completions.
The app relies on a brilliant shared container architecture (SharedModuleContainer, DynamicBottomNav, LateralMenu) that allows the UI to dynamically swap its entire context, colors, and layout depending on which Dimension the user is currently navigating. And most recently, we've rigorously set it up to be fully localized into 6 different languages from the ground up!

