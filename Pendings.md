# Pending Items

*This file tracks pending items and tasks as they arise during development.*

- **Dynamic Startup Route**: The app is currently hard-coded to boot directly into the `Vita-Mental Teachings` screen (`initialLocation: '/teachings'`). Once local storage (e.g., `shared_preferences`) is integrated, this should be refactored to read the user's last visited Dimension/Screen and dynamically route them to that sub-app upon startup.
- **JSON Serialization (Data Models)**: (Completado) Implementado con `freezed` y validado obteniendo todas las 14 tablas desde Supabase.
- **Supabase Integration**: (Completado) Tablas y estructuras base creadas exitosamente.
- **Supabase Row Level Security (RLS)**: Las tablas fueron creadas, pero la seguridad RLS (Row Level Security) está deshabilitada. Queda pendiente configurar e implementar las políticas de seguridad en Supabase para proteger el acceso a los datos.
