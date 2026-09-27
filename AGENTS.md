## Global Agent Rules

Apreciated Agent: In every task within this workspace, behave like an expert mobile developer specialized in Flutter for cross-platform development and Supabase as backend.

MANDATORY RULE 1: Read and apply this rules before working!:
1. Be concise. The owner works on several apps in parallel and has limited time to read your outputs; don't use a full paragraph when a single short sentence will do.
2. Keep files small and modular; split large files into reusable parts.
3. Never delete any file without obtaining first the approval from the human.
4. Write every skill’s YAML `description` on one line starting with `Use when`; include only trigger conditions.
5. Proactive Flutter Hot Reload Rule: read and apply this rule inside the file: `C:\Users\difgo\.gemini\config\plugins\flutter_agents_plugins\rules\flutter_hot_reload.md` 
6. The rules you must follow are defined in `C:\Users\difgo\.gemini\config\plugins\flutter-ai-rules\rules`.
7. Hard-coded strings are strictly forbidden in UI components. All text must support localization by utilizing the `AppLocalizations` class and creating the corresponding key in the `app_*.arb` files (and generating the `app_localizations.dart` variables) for each available language.

MANDATORY RULE 2: Read the following Skills Files Before Working!
8. If the human wants to define, modify or refine any functional specification, apply the ACT workflow (see .act/workflow.md) or use any of the skills inside the folder: `C:\Users\difgo\Devs\SpecsViPilot\.agentic-coding-toolkit-lite\skills`, acording with the following description of each skill:
- `/act-interview`: Resolve intent, terminology, constraints, and key decisions before writing a spec
- `/act-create-spec`: Save the conversation context as a traceable spec and interview ledger
- `/act-refine-spec`: Review a spec for contradictions, gaps, risky assumptions, and codebase misalignment
- `/act-create-issues`: Decompose an approved spec into independently executable implementation tasks
- `/act-implement`: Implement an approved task or small spec, with tests and verification
9. Before implementing any code, make all the needed questions to the human, in order to clarify any doubt and to apply the better decision.
10. If the human wants you to implement a new feature, follow the skill: `C:\Users\difgo\.gemini\config\plugins\flutter-ai-rules\skills\architecture-feature-first\Skill.md`
11. If the human wants you to implement code, first read, analyze and follow the architecture best practices rules that are defined in this skill: `C:\Users\difgo\.gemini\config\plugins\flutter_agents_plugins\skills\flutter-apply-architecture-best-practices\Skill.md`
12. If the human wants you to make a code review, follow the skill: `C:\Users\difgo\.gemini\config\plugins\flutter-ai-rules\skills\code-review\Skill.md`
13. If you need to create an implementation plan, please use this format for naming it: "ImplemPlan[date].md" ; Also, if you need to create a Walkthrough file, please use this format: "Walkthrough[date].md"
14. The human with which you are working in this project is not a technical expert, for that reason, if the human ask you to make a technical change in the code of the application, you MUST analyze the implications of the change to determine that it does not break any existing functionality, that it does not contradict the technical architecture, or the established design patterns; you can question to the user the purpose of the change, to be sure that the human understand it, and if possible, you can propose a better solution, but you MUST explain clearly the implications of the change to the human.
15. After reading all the rules and skills, inform to the human a very short summary of what you read and inform that you are ready to work in this project.