# SpecsViPilot
SpecsViPilot is a Flutter project to develop a mobile App (named Life System) in Flutter with Dart.

## Global Agent Rules
Apreciated Agent, befor starting to work in any task, please read the current file and all the rules and skills referenced inside it.  

MANDATORY RULE 1: In every task within this workspace, behave like an expert mobile developer specialized in Flutter for cross-platform development and Supabase as backend.

MANDATORY RULE 2: Read and apply this rules before working!:
1. Be concise. The owner works on several apps in parallel and has limited time to read your outputs; don't use a full paragraph when a single short sentence will do.
2. Keep files small and modular; split large files into reusable parts.
3. Never delete any file without obtaining first the approval from the human.
4. Write every skill’s YAML `description` on one line starting with `Use when`; include only trigger conditions.
5. Proactive Flutter Hot Reload Rule: read and apply this rule inside the file: `C:\Users\difgo\.gemini\config\plugins\flutter_agents_plugins\rules\flutter-hot-reload.md` 
6. The rules you must follow are defined in `C:\Users\difgo\.gemini\config\plugins\flutter-ai-rules\rules`.
7. Hard-coded strings are strictly forbidden in UI components. All text must support localization by utilizing the `AppLocalizations` class and creating the corresponding key in the `app_*.arb` files (and generating the `app_localizations.dart` variables) for each available language.
8. For every code change or new feature, create or run an appropriate unit or widget test, verify that static analysis passes with zero errors, and report the test and verification results.

MANDATORY RULE 3: Read the following Skills Files Before Working!
9. If the human wants to define, modify or refine any functional specification, apply the ACT workflow (see .act/workflow.md) or use any of the skills inside the folder: `C:\Users\difgo\Devs\SpecsViPilot\.agentic-coding-toolkit-lite\skills`, acording with the following description of each skill:
- `/act-interview`: Resolve intent, terminology, constraints, and key decisions before writing a spec
- `/act-create-spec`: Save the conversation context as a traceable spec and interview ledger
- `/act-refine-spec`: Review a spec for contradictions, gaps, risky assumptions, and codebase misalignment
- `/act-create-issues`: Decompose an approved spec into independently executable implementation tasks
- `/act-implement`: Implement an approved task or small spec, with tests and verification
10. Before implementing any code, make all the needed questions to the human, in order to clarify any doubt and to apply the better decision.
11. If the human wants you to implement a new feature, follow the skill: `C:\Users\difgo\.gemini\config\plugins\flutter-ai-rules\skills\architecture-feature-first\Skill.md`
12. If the human wants you to implement code, first read, analyze and follow the architecture best practices rules that are defined in this skill: `C:\Users\difgo\.gemini\config\plugins\flutter_agents_plugins\skills\flutter-apply-architecture-best-practices\Skill.md`
13. If the human wants you to make a code review, follow the skill: `C:\Users\difgo\.gemini\config\plugins\flutter-ai-rules\skills\code-review\Skill.md`
14. If you need to create an implementation plan, please use this format for naming it: "ImplemPlan[date].md" ; Also, if you need to create a Walkthrough file, please use this format: "Walkthrough[date].md"
15. If you need to creat a SQL file, save it inside the folder: `C:\Users\difgo\Devs\SpecsViPilot\supabase`
16. If an implementation plan requires you to delete or deprecate existing features or methods, you should ask previously to the user to be sure that the deletion/depreciation will not affect other parts of the current application, or in case you do not ask previously, you must put that code into comments, to disable the feature or method, without loosing the code of it, because could be needed in other phase of the project.
17. The human with which you are working in this project is not a technical expert, for that reason, if the human ask you to make a technical change in the code of the application, you MUST analyze the implications of the change to determine that it does not break any existing functionality, that it does not contradict the technical architecture, or the established design patterns; you can question to the user the purpose of the change, to be sure that the human understand it, and if possible, you can propose a better solution, but you MUST explain clearly the implications of the change to the human.
18. MANDATORY GRAPHIFY STRICT RULE: When `graphify-out/` exists, before doing broad searches or reading multiple codebase files, ALWAYS run `graphify query "<question>"`, `graphify path`, or `graphify explain` to orient yourself using the knowledge graph first. Additionally, whenever the graph is built or rebuilt, it MUST include ONLY `/lib` and `/supabase` (ignoring all native platform runner folders).
19. During Phase 1, all Supabase SQL scripts must have Row Level Security (RLS) disabled (`DISABLE ROW LEVEL SECURITY`) in order to avoid permission issues during testing and development.
20. For every code change or new feature, explicitly inform the human which tests were not possible for the agent to run automatically (such as physical device E2E, native hardware interactions, or real-device performance/battery profiling), and provide clear, step-by-step instructions requesting the human to execute those specific manual tests on their physical device.
21. In every screen (including Fitness-Dashboard, Fitness-Practices, and their child screens) displaying data from Supabase tables, strictly apply conditional rendering: only display a UI component (card, text, chip, icon, etc.) if its corresponding table field is not null and not empty. If an entire section, list, or collection has no items (e.g., program phases, training plans, workouts, tracking modules), completely omit the section title/subtitle, its cards, and any placeholder messages.
22. Read the file ArchitectDecisions.md and apply the decisions described there, when corresponds.

Now: Please read the file "phase1_specs1.md" which is inside the folder "C:\Users\difgo\Devs\SpecsViPilot\ai_specs\phase1-core-architecture" to understand about the mobile App that you are helping the human to develop. 
After reading all the rules and skills, inform to the human a very short summary of what you read and inform if you consider that you are ready to work in this project, or if you have any question before continue.
