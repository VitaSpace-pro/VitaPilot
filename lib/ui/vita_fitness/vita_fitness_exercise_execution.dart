import 'package:flutter/material.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/domain/models/workout_plan.dart';
import 'package:vita_pilot/domain/models/workout.dart';
import 'package:vita_pilot/domain/models/exercise_prescription.dart';
import 'package:go_router/go_router.dart';

class VitaFitnessExerciseExecution extends StatelessWidget {
  final Object? payload;

  const VitaFitnessExerciseExecution({super.key, this.payload});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final isWorkoutPlan = payload is WorkoutPlan;
    final isWorkout = payload is Workout;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.exerciseExecution),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isWorkoutPlan) ...[
              const Text('Workouts in this Plan:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...((payload as WorkoutPlan).workouts).map((w) => Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text('• ${w.name}', style: const TextStyle(fontSize: 16)),
              )),
              const SizedBox(height: 24),
              
              // Do not remove the other parts for Workout Plans
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.black87,
                child: const Center(
                  child: Icon(Icons.play_circle_outline, color: Colors.white, size: 64),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCounterCard('Series', '2 / 4'),
                  _buildCounterCard('Reps', '10 / 12'),
                ],
              ),
              const SizedBox(height: 24),
              const Text('Countdown Timer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('00:45', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
              const Spacer(),
            ],

            if (isWorkout) ...[
              const Text('Exercises in this Workout:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  itemCount: (payload as Workout).exercises.length,
                  itemBuilder: (context, index) {
                    final exercise = (payload as Workout).exercises[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      child: ListTile(
                        leading: const Icon(Icons.fitness_center),
                        title: Text(exercise.definition?.name ?? 'Unknown Exercise'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.info_outline),
                              onPressed: () => _showExerciseDetails(context, exercise),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                context.push('/single_exercise_execution', extra: exercise);
                              },
                              child: const Text('Play'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],

            /*
            COMMENTED OUT AS REQUESTED FOR WHEN WE WILL NEED IT SOON:
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.black87,
              child: const Center(
                child: Icon(Icons.play_circle_outline, color: Colors.white, size: 64),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCounterCard('Series', '2 / 4'),
                _buildCounterCard('Reps', '10 / 12'),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Countdown Timer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('00:45', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
            const Spacer(),
            */

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(l10n.endExercise),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildCounterCard(String title, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  void _showExerciseDetails(BuildContext context, ExercisePrescription exercise) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(exercise.definition?.name ?? 'Details'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Definition', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                const Divider(),
                _buildDetailRow('Pattern:', exercise.definition?.movementPattern),
                _buildDetailRow('Primary Goal:', exercise.definition?.primaryGoal),
                _buildDetailRow('Difficulty:', exercise.definition?.level),
                _buildDetailRow('Default Resistance:', exercise.definition?.defaultResistanceType),
                _buildDetailRow('Order Index:', exercise.definition?.orderIndex?.toString()),
                _buildDetailRow('Description:', exercise.definition?.description),
                _buildDetailRow('Instructions:', exercise.definition?.instructions),
                
                const SizedBox(height: 16),
                const Text('Prescription', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                const Divider(),
                _buildDetailRow('Sets:', exercise.sets?.toString()),
                _buildDetailRow('Repetitions:', exercise.repetitions?.toString()),
                _buildDetailRow('Duration (s):', exercise.durationSeconds?.toString()),
                _buildDetailRow('Rest (s):', exercise.restSeconds?.toString()),
                _buildDetailRow('Distance:', exercise.distance?.toString()),
                _buildDetailRow('Load:', exercise.load != null ? '${exercise.load} ${exercise.loadUnit ?? ''}' : null),
                _buildDetailRow('Tempo:', exercise.tempo),
                _buildDetailRow('Intensity RPE:', exercise.intensityRPE?.toString()),
                _buildDetailRow('Intensity RIR:', exercise.intensityRIR?.toString()),
                _buildDetailRow('Cadence:', exercise.cadence?.toString()),
                _buildDetailRow('Frequency:', exercise.frequency),
                _buildDetailRow('Calories Burned:', exercise.caloriesBurned?.toString()),
                
                _buildDetailRow('Resistance Type:', exercise.resistanceType),
                _buildDetailRow('Resistance Qty:', exercise.resistanceQuantity?.toString()),
                _buildDetailRow('Resistance Value:', exercise.resistanceValue != null ? '${exercise.resistanceValue} ${exercise.resistanceUnit ?? ''}' : null),
                _buildDetailRow('Resistance Side:', exercise.resistanceSide),
                _buildDetailRow('Resistance Equipment ID:', exercise.resistanceEquipmentId),
                _buildDetailRow('Resistance Configuration:', exercise.resistanceConfiguration),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(value),
        ],
      ),
    );
  }
}
