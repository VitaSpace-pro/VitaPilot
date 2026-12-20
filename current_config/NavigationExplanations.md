 Please trace this:  What connects _rootNavigatorKey, _shellNavigatorKey, and appRouter to the rest of the navigation system?

Here is the trace of how _rootNavigatorKey, _shellNavigatorKey, and appRouter connect to the rest of the navigation system:

[lib/main.dart]
   └── MaterialApp.router(routerConfig: appRouter)
          │
          ▼
[lib/core/routing/app_router.dart]
   ├── appRouter (GoRouter instance)
   │
   ├── _rootNavigatorKey (Top-Level Navigator)
   │     └── Drives full-screen screens OUTSIDE the MainScaffold shell (parentNavigatorKey: _rootNavigatorKey):
   │           • /onboarding (OnboardingScreen)
   │           • /settings (SettingsScreen)
   │           • /edit-profile, /notifications, /privacy-policy, /terms, /submit-suggestions
   │           • /add-new-program, /acquire-programs, /downloaded-content
   │           • /fitness-exercise-execution, /fitness-rest-logger, /fitness-purchase-programs
   │
   └── _shellNavigatorKey (Inner Shell Navigator)
         └── Embedded inside ShellRoute -> MainScaffold(child: child)
               ├── LateralMenu (sidebar: switches dimension or opens full-screen routes)
               ├── DynamicBottomNav (bottom tabs: reacts to NavigationViewModel)
               └── Nested Routes (rendered within shell body):
                     • /          (Home / Dashboard: VitaMental / VitaFitness)
                     • /teachings (Teachings Container)
                     • /practices (Practices & Evaluations)
                     • /progress  (Analysis & Progress)
Key Observations from the Knowledge Graph:

  
Separation of Shell vs. Full-Screen Contexts: _rootNavigatorKey handles modal/fullscreen workflows where drawer and bottom navigation are hidden, while _shellNavigatorKey preserves the MainScaffold state across tabs.

  
Why They Were Flagged as Low-Degree Nodes: Because _rootNavigatorKey and _shellNavigatorKey are file-private variables (_), their references exist only within app_router.dart, and appRouter is only consumed as a configuration attribute in lib/main.dart.