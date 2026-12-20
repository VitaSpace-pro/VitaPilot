single_exercise_execution_screen.dart has been updated with the following enhancements:

Changes Applied
Cadence / Tempo Parser:
Added _parseCadenceSeconds(cadence) to parse standard tempo notations (e.g., '2-0-1-0' → 2 + 0 + 1 + 0 = 3s 2+0+1+0=3s per repetition; defaults to 3s if unspecified).

Dynamic Work Interval Calculation (Time Under Tension):
Added _calculateWorkDuration():
Time-based exercises: Uses durationSeconds directly when provided (e.g., planks, timed intervals).
Rep-based exercises: Computes Time Under Tension: reps × secondsPerRep
reps×secondsPerRep (e.g., 10 reps × 3s tempo = 00:30, resolving the static 00:00 issue).

Bioenergetic Rest & Set Transitions:
During the work interval, the Countdown Timer counts down the set duration in Purple while pacing the remaining reps.
When the set finishes, it automatically transitions into the Rest Period (_isResting = true), turning the Countdown Timer Green to count down the rest interval (restSeconds, e.g., 01:30 → 00:00).
Once rest concludes, it advances to the next set.