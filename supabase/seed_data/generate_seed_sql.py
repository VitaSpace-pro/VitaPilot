import csv
import os

SEED_DIR = r"c:\Users\difgo\Devs\SpecsViPilot\supabase\seed_data"
SQL_FILE = os.path.join(SEED_DIR, "seed.sql")

# Order of insertion to respect foreign key constraints
ORDER = [
    "dimensions",
    "categories",
    "category_translations",
    "tags",
    "tag_translations",
    "fitness_programs",
    "fitness_program_translations",
    "tracking_modules",
    "tracking_module_translations",
    "tracking_measurements",
    "workout_plans",
    "workout_plan_translations",
    "workouts",
    "workout_translations",
    "workout_tags",
    "activities",
    "activity_translations",
    "habits",
    "habit_translations",
    "exercise_definitions",
    "exercise_definition_translations",
    "exercise_definition_tags",
    "exercise_prescriptions"
]

def format_value(val):
    if val is None or val.strip() == "":
        return "NULL"
    # Try to determine if it's a number
    try:
        float(val)
        # return string if it starts with 0 and is not '0' just in case, otherwise it's a number
        if val.startswith('0') and len(val) > 1 and '.' not in val:
            pass # treat as string
        else:
            return val
    except ValueError:
        pass
        
    # Check if boolean
    if val.lower() == 'true':
        return 'true'
    if val.lower() == 'false':
        return 'false'
        
    # Escape quotes
    escaped = val.replace("'", "''")
    return f"'{escaped}'"

def generate_sql():
    with open(SQL_FILE, 'w', encoding='utf-8') as sql_f:
        sql_f.write("-- VITA-PILOT SEED DATA\n")
        sql_f.write("-- Auto-generated from CSV files\n\n")
        
        for table in ORDER:
            csv_path = os.path.join(SEED_DIR, f"{table}.csv")
            if not os.path.exists(csv_path):
                print(f"Skipping {table} (file not found)")
                continue
                
            with open(csv_path, 'r', encoding='utf-8') as csv_f:
                reader = csv.DictReader(csv_f)
                rows = list(reader)
                if not rows:
                    continue
                    
                fields = reader.fieldnames
                sql_f.write(f"-- Table: {table}\n")
                
                # We do batched inserts for efficiency
                values_lists = []
                for row in rows:
                    vals = []
                    for f in fields:
                        vals.append(format_value(row[f]))
                    values_lists.append(f"({', '.join(vals)})")
                
                fields_str = ', '.join(fields)
                values_str = ',\n  '.join(values_lists)
                sql_f.write(f"INSERT INTO {table} ({fields_str}) VALUES\n  {values_str};\n\n")
                
    print(f"Generated {SQL_FILE}")

if __name__ == "__main__":
    generate_sql()
