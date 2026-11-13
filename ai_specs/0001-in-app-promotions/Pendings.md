The feature of in-app-promotions was partially implemented. We have:
- A table for program promotions in Supabase.
- A script to seed the table with sample data.
- A feature flag `in-app-promotions` enabled.

But there is something that needs to be improved: 
- When the user touches over the promoted program, it is re-directed to the "Purchase Programs" screen, and the first program that should appear in the list should be the one that is being promoted, but that is not happening, it should be corrected.    