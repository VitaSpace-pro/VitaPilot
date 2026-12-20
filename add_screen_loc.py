import json
import glob

new_entries = {
    "programPhases": {
        "en": "Program Phases",
        "es": "Fases del Programa",
        "de": "Programmphasen",
        "fr": "Phases du Programme",
        "it": "Fasi del Programma",
        "pt": "Fases do Programa"
    },
    "phase": {
        "en": "Phase",
        "es": "Fase",
        "de": "Phase",
        "fr": "Phase",
        "it": "Fase",
        "pt": "Fase"
    },
    "of": {
        "en": "of",
        "es": "de",
        "de": "von",
        "fr": "sur",
        "it": "di",
        "pt": "de"
    },
    "active": {
        "en": "Active",
        "es": "Activo",
        "de": "Aktiv",
        "fr": "Actif",
        "it": "Attivo",
        "pt": "Ativo"
    },
    "inProgress": {
        "en": "In Progress",
        "es": "En Progreso",
        "de": "In Bearbeitung",
        "fr": "En Cours",
        "it": "In Corso",
        "pt": "Em Progresso"
    },
    "locked": {
        "en": "Locked",
        "es": "Bloqueado",
        "de": "Gesperrt",
        "fr": "Verrouillé",
        "it": "Bloccato",
        "pt": "Bloqueado"
    },
    "physiologicalFocus": {
        "en": "Physiological Focus",
        "es": "Enfoque Fisiológico",
        "de": "Physiologischer Fokus",
        "fr": "Objectif Physiologique",
        "it": "Focus Fisiologico",
        "pt": "Foco Fisiológico"
    },
    "entryGate": {
        "en": "Entry Gate",
        "es": "Criterio de Entrada",
        "de": "Eingangskriterien",
        "fr": "Critère d'Entrée",
        "it": "Criterio di Ingresso",
        "pt": "Critério de Entrada"
    },
    "exitGate": {
        "en": "Exit Gate",
        "es": "Criterio de Salida",
        "de": "Ausgangskriterien",
        "fr": "Critère de Sortie",
        "it": "Criterio di Uscita",
        "pt": "Critério de Saída"
    },
    "activeTrainingPlan": {
        "en": "Active Training Plan",
        "es": "Plan de Entrenamiento Activo",
        "de": "Aktiver Trainingsplan",
        "fr": "Plan d'Entraînement Actif",
        "it": "Piano di Allenamento Attivo",
        "pt": "Plano de Treino Ativo"
    },
    "frequency": {
        "en": "Frequency",
        "es": "Frecuencia",
        "de": "Häufigkeit",
        "fr": "Fréquence",
        "it": "Frequenza",
        "pt": "Frequência"
    },
    "duration": {
        "en": "Duration",
        "es": "Duración",
        "de": "Dauer",
        "fr": "Durée",
        "it": "Durata",
        "pt": "Duração"
    },
    "split": {
        "en": "Split",
        "es": "División",
        "de": "Split",
        "fr": "Répartition",
        "it": "Divisione",
        "pt": "Divisão"
    },
    "pattern": {
        "en": "Pattern",
        "es": "Patrón",
        "de": "Muster",
        "fr": "Modèle",
        "it": "Schema",
        "pt": "Padrão"
    },
    "currentWeekWorkouts": {
        "en": "Current Week Workouts",
        "es": "Entrenamientos de la Semana Actual",
        "de": "Workouts der aktuellen Woche",
        "fr": "Entraînements de la Semaine Actuelle",
        "it": "Allenamenti della Settimana Corrente",
        "pt": "Treinos da Semana Atual"
    },
    "week": {
        "en": "Week",
        "es": "Semana",
        "de": "Woche",
        "fr": "Semaine",
        "it": "Settimana",
        "pt": "Semana"
    },
    "weeksTotal": {
        "en": "Weeks Total",
        "es": "Semanas en Total",
        "de": "Wochen Gesamt",
        "fr": "Semaines au Total",
        "it": "Settimane Totali",
        "pt": "Semanas no Total"
    },
    "overallProgress": {
        "en": "Overall Progress",
        "es": "Progreso General",
        "de": "Gesamtfortschritt",
        "fr": "Progrès Global",
        "it": "Progresso Globale",
        "pt": "Progresso Geral"
    },
    "daysPerWeek": {
        "en": "Days/Wk",
        "es": "Días/Sem",
        "de": "Tage/Wo",
        "fr": "Jours/Sem",
        "it": "Giorni/Sett",
        "pt": "Dias/Sem"
    }
}

arb_files = glob.glob("lib/l10n/*.arb")

for file in arb_files:
    lang = file.split("app_")[1].split(".arb")[0]
    with open(file, "r", encoding="utf-8") as f:
        data = json.load(f)
    
    for key, trans in new_entries.items():
        data[key] = trans.get(lang, trans["en"])
            
    with open(file, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=4, ensure_ascii=False)
        f.write("\n")

print(f"Updated {len(arb_files)} ARB files successfully.")
