# Pending Items

*This file tracks pending items and tasks as they arise during development.*

- **Dynamic Startup Route**: The app is currently hard-coded to boot directly into the `Vita-Mental Teachings` screen (`initialLocation: '/teachings'`). Once local storage (e.g., `shared_preferences`) is integrated, this should be refactored to read the user's last visited Dimension/Screen and dynamically route them to that sub-app upon startup.
- **JSON Serialization (Data Models)**: (Completado) Implementado con `freezed` y validado obteniendo todas las 14 tablas desde Supabase.
- **Supabase Integration**: (Completado) Tablas y estructuras base creadas exitosamente.
- **Supabase Row Level Security (RLS)**: Las tablas fueron creadas, pero la seguridad RLS (Row Level Security) está deshabilitada. Queda pendiente configurar e implementar las políticas de seguridad en Supabase para proteger el acceso a los datos.
- **Offline Video/Media Playback**: Currently, the video player streams media directly from Supabase via `VideoPlayerController.networkUrl`. To strictly comply with Phase 1 constraints (Offline Capability once custom content is downloaded), we need to implement a downloading system to save videos/images to the device's local storage and then execute them locally via `VideoPlayerController.file`.
- **Date Synchronization & UI**: The calculated start/end dates of a `WorkoutPlan` need to be officially reflected and wired into the UI to show the user their temporal progress.
- **Vita-Mental Tracking Modules Junction**: If Tracking Modules are officially extended to Improv Programs and Paths in the future, we must create `improv_program_tracking_modules` many-to-many junction tables in the database to link them.
- **Build Runner Automation**: The app crashes occasionally when data models are heavily refactored or renamed. We need to document or automate a mandatory `dart run build_runner clean` workflow before `build_runner build` is executed.
