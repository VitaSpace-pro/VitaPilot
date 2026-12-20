# Spec: Life System SuperApp Core Architecture & Containers (Phase 1)

## 1. Overview
Life System is a SuperApp designed for human transformation. It acts as a shell that dynamically loads personalized content for various dimensions of a user's life (Health, Fitness, Mindset, etc.). This specification outlines the core structure, the general screen containers, and the specific modules for the Life-Mental and Life-Fitness sub-apps.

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
2. **Categories:** Sub-classifications within a dimension (e.g., in Life-Mental: Ser, Sentir, Pensar).
3. **Transformation Programs:** The actual product sold to the user.
   - **Permanent Programs (ImprovProgram):** Have an objective, a plan composed of repetitive habits, one-time activities, and metrics/self-evaluations for tracking.
   - **Temporal Programs (ImprovPath):** Project-like plans with a start and end date, a main objective, partial goals, repetitive habits, one-time activities, metrics, and self-evaluations.
4. **Habits & Activities:** Granular actions the user must take. These are mapped to the program's level (Level 1: Beginner, level 2: intermediate, level 3: advanced, level 4: master, Level 5: God).

## 4. Core Navigation Layout
Because Life System is a SuperApp containing multiple sub-apps, navigation is split into two main axes:

- **Lateral Menu (Sidebar):** Used to switch between the active Dimension/Sub-App (e.g., switching from Life-Mental to Life-Fitness); Selecting a dimension here changes the context of the entire app. The lateral menu should have this options:
 **Life-Mental**: To switch to the SubApp focused on mental development.
 **Life-Fitness**: To switch to the SubApp focused on physical development.
 **An horizontal Divider**
 **Add new program**: To download and activate a purchased program or a free program from the store.
 **Settings** (Profile, language, theme, notifications, etc.) is also accessed from this lateral menu, rather than being a module inside the sub-apps.
 **Adquire Programs or Modules**: To explore which other programs or modules are available in lifeSpace, to buy them.


- **Bottom Navigation Bar:** Changes dynamically based on the Dimension selected in the lateral menu. It provides access to the general modules of that specific Sub-App (e.g., Dashboard, Teachings, Practices, Progress).

## 5. General Modules (Shared across Sub-Apps)
Most Sub-Apps will share these baseline modules/screens:
1. **Dashboard (Home):** Daily view, active programs, upcoming activities, and achievements.
2. **Teachings:** Micro-educational content (videos, audios, podcasts, images, text).
3. **Practices & Evaluations:** Interfaces to execute teachings, register actions, and evaluate learnings.
4. **Analysis & Progress:** Visualizations of consistency, metric tracking, and progress charts.
5. **Rewards:** System for celebrating achievements.
6. **Social & Support:** Social sharing, Virtual Coach Chat, and Professional Chat.

## 6. Life-Mental Sub-App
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

## 7. Life-Fitness Sub-App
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


## 8. More details for the SuperApp Life System:

### 8.1. **Localization**
The SuperApp and all its sub-apps and modules must be available in at least the following six languages: English, Spanish, Portuguese, French, Italian, and German. All localization strings must be available within the SuperApp and all sub-apps, even if specific user content has not yet been received.

### 8.2. **Settings option**
When the user taps the Settings icon, a new screen should open with the following options:
•	Switch between dark mode and light mode.
•	Option to change the language:
•	Edit profile: first name, last name, gender, age, weight, height, password change (changing the email address should not be allowed); city, and change of distance and temperature units.
•	Notifications
•	Include Privacy Policy.
•	Include Disclaimers and Terms of Use.
•	Submit suggestions –> A form should appear with 3 questions and 3 text input fields for responses.

### 8.3. **Adquire Programs Or Modules**
From the SuperApp Life System, using the "Acquire Programs or Modules" option in the lateral menu, users can purchase and activate other improvement programs or modules to track progress on habits or activities or excercises related to their specific goals; The additional tracking modules are all related to make measures that help to determine if a main goal of an improvement program has been achieved; In order to implement this feature, a data structure is required to identify whether each tracking module has been purchased, its activation status, and the improvement program to which it belongs.

### 8.4. **Off-line execution Rule**
All the sub apps that comose the SuperApp Life System, should work off-line , all the contente for the user should be downloaded to the device each time that the user purchase or receive an improvement program; and during the offline execution of the app, all user data should be stored locally and will not be sent to the cloud.


## 9. Summary of the progress:
All the requirements, specifications, and designs for Phase 1 (Core Architecture) of the Life System SuperApp have been reviewed, analyzed, and processed. All the code of phase1_specs1 was done, tested and is working correctly.