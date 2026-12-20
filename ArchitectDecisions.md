# Architecture Decisions and Design Decisions (ADD)

## Client-Side Defensive Deserialization

When a designing a script that downloads tables from supabase, apply this:

**In the mobile app's domain models:**

- Every `List<String>` and `List<dynamic>` model field uses `json_list_helpers.dart` (`readStringList` and `readDynamicList`).
- Even if a field is accidentally uploaded as a raw JSON string `"[...]"` or Postgres array string `"{...}"`, the mobile app will automatically parse it and never crash.
