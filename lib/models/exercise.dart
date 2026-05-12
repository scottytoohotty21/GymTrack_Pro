enum ExerciseType { resistance, cardio, bodyweight }

class Exercise {
  final String id;
  final String name;
  final ExerciseType type;
  final String muscleGroup;
  
  // These store your best-ever stats for celebrations!
  double maxWeight;
  int maxReps;
  int maxSets;
  double maxVolume;

  Exercise({
    required this.id,
    required this.name,
    required this.type,
    required this.muscleGroup,
    this.maxWeight = 0.0,
    this.maxReps = 0,
    this.maxSets = 0,
    this.maxVolume = 0.0,
  });

  // This function checks for a PB and returns what was broken
  List<String> checkForPBs(double weight, int reps, int sets) {
    List<String> brokenRecords = [];
    double volume = weight * reps * sets;

    if (weight > maxWeight) {
      maxWeight = weight;
      brokenRecords.add("Weight");
    }
    if (reps > maxReps) {
      maxReps = reps;
      brokenRecords.add("Reps");
    }
    if (sets > maxSets) {
      maxSets = sets;
      brokenRecords.add("Sets");
    }
    if (volume > maxVolume) {
      maxVolume = volume;
      brokenRecords.add("Total Volume");
    }
    
    return brokenRecords;
  }
}
