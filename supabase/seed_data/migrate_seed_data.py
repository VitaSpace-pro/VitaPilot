import csv
import os

SEED_DIR = r"c:\Users\difgo\Devs\SpecsViPilot\supabase\seed_data"

# Mapping of table name to the text fields that need to be moved to its translation table
TRANSLATION_MAPPINGS = {
    "categories": {"fields": ["name"]},
    "tags": {"fields": ["name"]},
    "fitness_programs": {"fields": ["name", "level", "main_goal", "intermediate_goals"]},
    "workout_plans": {"fields": ["name"]},
    "workouts": {"fields": ["name"]},
    "activities": {"fields": ["name", "description"]},
    "habits": {"fields": ["name", "description"]},
    "tracking_modules": {"fields": ["name", "description"]},
    "exercise_definitions": {"fields": ["name", "description", "instructions", "difficulty_level"], "rename": {"difficulty_level": "level"}}
}

def process_files():
    for table, config in TRANSLATION_MAPPINGS.items():
        base_file = os.path.join(SEED_DIR, f"{table}.csv")
        if not os.path.exists(base_file):
            print(f"File not found: {base_file}")
            continue
            
        trans_file = os.path.join(SEED_DIR, f"{table[:-1] if table.endswith('s') else table}_translations.csv")
        if table == "categories":
            trans_file = os.path.join(SEED_DIR, "category_translations.csv")
        elif table == "activities":
            trans_file = os.path.join(SEED_DIR, "activity_translations.csv")
            
        fields_to_move = config["fields"]
        renames = config.get("rename", {})
        
        main_rows = []
        trans_rows = []
        
        with open(base_file, 'r', encoding='windows-1252') as f:
            reader = csv.DictReader(f)
            fieldnames = reader.fieldnames
            
            main_fields = [f for f in fieldnames if f not in fields_to_move]
            
            # Translation fields
            trans_fields = ["id", f"{table[:-1] if table.endswith('s') and table not in ['categories', 'activities'] else ('category' if table == 'categories' else ('activity' if table == 'activities' else table))}_id", "language_code"]
            for f in fields_to_move:
                trans_fields.append(renames.get(f, f))
            
            trans_id = 1
            for row in reader:
                # Build main row
                main_row = {k: row[k] for k in main_fields}
                main_rows.append(main_row)
                
                entity_id = row['id']
                
                # Build Spanish translation row (since original text is Spanish)
                trans_row_es = {
                    "id": trans_id,
                    trans_fields[1]: entity_id,
                    "language_code": "es"
                }
                for f in fields_to_move:
                    trans_row_es[renames.get(f, f)] = row[f]
                trans_rows.append(trans_row_es)
                trans_id += 1
                
                # Build English translation row (mock translation)
                trans_row_en = {
                    "id": trans_id,
                    trans_fields[1]: entity_id,
                    "language_code": "en"
                }
                for f in fields_to_move:
                    val = row[f]
                    # just prepend [EN] to mock English if it has text
                    if val.strip():
                        if f == "difficulty_level" or f == "level":
                            trans_row_en[renames.get(f, f)] = val # levels are in english already
                        else:
                            trans_row_en[renames.get(f, f)] = f"[EN] {val}"
                    else:
                        trans_row_en[renames.get(f, f)] = val
                trans_rows.append(trans_row_en)
                trans_id += 1

        # Write main table
        with open(base_file, 'w', encoding='utf-8', newline='') as f:
            writer = csv.DictWriter(f, fieldnames=main_fields)
            writer.writeheader()
            writer.writerows(main_rows)
            
        # Write translation table
        with open(trans_file, 'w', encoding='utf-8', newline='') as f:
            writer = csv.DictWriter(f, fieldnames=trans_fields)
            writer.writeheader()
            writer.writerows(trans_rows)
            
        print(f"Processed {table}: split into {table}.csv and {os.path.basename(trans_file)}")

if __name__ == "__main__":
    process_files()
