import json
import glob

translations = {
    "activeProgramsSubtitle": {
        "en": "Active Programs",
        "es": "Programas Activos",
        "pt": "Programas Ativos",
        "fr": "Programmes Actifs",
        "it": "Programmi Attivi",
        "de": "Aktive Programme"
    },
    "workoutPlans": {
        "en": "Workout Plans",
        "es": "Planes de Entrenamiento",
        "pt": "Planos de Treino",
        "fr": "Plans d'entraînement",
        "it": "Piani di Allenamento",
        "de": "Trainingspläne"
    },
    "workouts": {
        "en": "Workouts",
        "es": "Entrenamientos",
        "pt": "Treinos",
        "fr": "Entraînements",
        "it": "Allenamenti",
        "de": "Trainingseinheiten"
    },
    "trackingModules": {
        "en": "Tracking Modules",
        "es": "Módulos de Seguimiento",
        "pt": "Módulos de Acompanhamento",
        "fr": "Modules de Suivi",
        "it": "Moduli di Monitoraggio",
        "de": "Tracking-Module"
    },
    "noProgramsAvailable": {
        "en": "No active programs currently available.",
        "es": "No hay programas activos disponibles.",
        "pt": "Nenhum programa ativo disponível no momento.",
        "fr": "Aucun programme actif actuellement disponible.",
        "it": "Nessun programma attivo attualmente disponibile.",
        "de": "Derzeit keine aktiven Programme verfügbar."
    },
    "noWorkoutPlans": {
        "en": "No workout plans",
        "es": "Sin planes de entrenamiento",
        "pt": "Nenhum plano de treino",
        "fr": "Aucun plan d'entraînement",
        "it": "Nessun piano di allenamento",
        "de": "Keine Trainingspläne"
    },
    "noWorkouts": {
        "en": "No workouts",
        "es": "Sin entrenamientos",
        "pt": "Nenhum treino",
        "fr": "Aucun entraînement",
        "it": "Nessun allenamento",
        "de": "Keine Trainingseinheiten"
    },
    "noTrackingModules": {
        "en": "No tracking modules",
        "es": "Sin módulos de seguimiento",
        "pt": "Nenhum módulo de acompanhamento",
        "fr": "Aucun module de suivi",
        "it": "Nessun modulo di monitoraggio",
        "de": "Keine Tracking-Module"
    }
}

arb_files = glob.glob("c:/Users/difgo/Devs/SpecsViPilot/lib/l10n/*.arb")

for file in arb_files:
    lang = file.split("app_")[1].split(".arb")[0]
    with open(file, "r", encoding="utf-8") as f:
        data = json.load(f)
    
    for key, trans in translations.items():
        if lang in trans:
            data[key] = trans[lang]
        else:
            data[key] = trans["en"]
            
    with open(file, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2, ensure_ascii=False)
