# Important Notes & Rules

- **Supabase Primary Keys**: The tables that hold `ImprovProgram` and `ImprovPath` MUST have `id` columns configured as Integer auto-incremental numbers (e.g., `int8` with Identity or `serial`).
- **Supabase Metrics Storage**: The data type `Map` inside the `ImprovProgram` and `ImprovPath` classes can hold several metrics, but they MUST be stored in Supabase as a `JSONB` column to preserve the flexible schema.
- **Supabase Data Fetching Strategy**: To minimize client-side logic, the app MUST use Supabase PostgREST "Nested Joins". Queries should fetch the full parent/child hierarchy in a single JSON response (e.g., fetching a Dimension, its Categories, and their ImprovPrograms) so the Flutter app does not have to perform ID matching manually.
- **Supabase Fitness Data Models**: The architecture explicitly separates generic tracking (`Activity`, `Habit`) from fitness routines (`Exercise`). The database must serve `Exercise` items with strict integer properties: `series`, `repetitions`, and `restTimeSeconds`.
- **Supabase Media Attachments JSON**: Activities, Habits, and Exercises optionally support multimedia. The backend should return the media data inside a nested JSON object under the `media` key. The structure must map to the `MediaAttachment` class and `MediaType` enum:
  ```json
  {
    "id": 1,
    "name": "Push-ups",
    "description": "Standard push-ups",
    "series": 3,
    "repetitions": 15,
    "restTimeSeconds": 60,
    "media": {
      "type": "video", // "video", "audio", or "image"
      "url": "https://example.com/video.mp4",
      "thumbnailUrl": "https://example.com/thumb.jpg"
    }
  }
  ```
- **Backend-Driven Data Structuring ("Fat Payloads")**: The Flutter data models and parsing logic MUST be kept as simple as possible ("dumb client"). All heavy lifting—including relational joins, array aggregations, date calculations (e.g., resolving day offsets into exact `recommendedDate`s), and data normalization—MUST be executed on the Supabase backend (via RPCs, Database Triggers, or Edge Functions). The backend is responsible for delivering fully resolved, ready-to-consume JSON structures so the mobile app does not need to perform additional processing to interpret relationships or schedules.
- **Independent Module Fetching (Late Purchases)**: Because classes like `TrackingModule` contain parent identifiers (e.g., `improvProgramId`), they are self-sufficient. If a user purchases an add-on module after downloading the main program, Supabase should send ONLY the JSON payload for that specific module (not the entire "Fat Payload" again). The Flutter app will read the `improvProgramId` from the module and append it locally to the correct program in memory/storage without needing to re-fetch the parent data.
- **Architectural Data Structuring (Dumb Client)**: Que por decisión arquitectónica, la estructura de los datos creados en la App en Dart y en Supabase debe ser diseñada para que todo el procesamiento sea hecho en Supabase antes de enviar los datos y que en la App, al momento de recibirlos, se asignen cada uno a su campo correcto. No será necesario realizar procesamiento adicional (como joins o cálculos locales) para desplegar los datos correctamente en la interfaz de usuario.
