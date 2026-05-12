import '../models/exercise.dart';

class LibraryManager {
  // Your library of exercises
  List<Exercise> exerciseLibrary = [
    Exercise(id: '1', name: 'Bench Press', type: ExerciseType.resistance, muscleGroup: 'Chest'),
    Exercise(id: '2', name: 'Squat', type: ExerciseType.resistance, muscleGroup: 'Legs'),
    Exercise(id: '3', name: 'Treadmill', type: ExerciseType.cardio, muscleGroup: 'Full Body'),
  ];

  // Logic to share with Laurie (Placeholder for Firebase)
  void shareWithPartner(String partnerName, String exerciseName, List<String> pbs) {
    if (pbs.isNotEmpty) {
      print("Alerting $partnerName: New PB in $exerciseName for ${pbs.join(', ')}!");
    }
  }
}
