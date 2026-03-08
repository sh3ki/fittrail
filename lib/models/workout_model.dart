enum WorkoutCategory { cardio, strength, flexibility, hiit, yoga, sports }

extension WorkoutCategoryExt on WorkoutCategory {
  String get label => const {
        WorkoutCategory.cardio: 'Cardio',
        WorkoutCategory.strength: 'Strength',
        WorkoutCategory.flexibility: 'Flexibility',
        WorkoutCategory.hiit: 'HIIT',
        WorkoutCategory.yoga: 'Yoga',
        WorkoutCategory.sports: 'Sports',
      }[this]!;

  String get emoji => const {
        WorkoutCategory.cardio: '🏃',
        WorkoutCategory.strength: '💪',
        WorkoutCategory.flexibility: '🤸',
        WorkoutCategory.hiit: '⚡',
        WorkoutCategory.yoga: '🧘',
        WorkoutCategory.sports: '⚽',
      }[this]!;

  int get colorIndex => index;
}

enum Difficulty { beginner, intermediate, advanced }

extension DifficultyExt on Difficulty {
  String get label => const {
        Difficulty.beginner: 'Beginner',
        Difficulty.intermediate: 'Intermediate',
        Difficulty.advanced: 'Advanced',
      }[this]!;
}

class Exercise {
  final String name;
  final int sets;
  final int reps;
  final int durationSeconds; // 0 if rep-based
  final String? notes;

  const Exercise({
    required this.name,
    this.sets = 1,
    this.reps = 0,
    this.durationSeconds = 0,
    this.notes,
  });
}

class Workout {
  final String id;
  final String title;
  final String description;
  final WorkoutCategory category;
  final Difficulty difficulty;
  final int durationMinutes;
  final int caloriesBurn;
  final List<Exercise> exercises;
  final List<String> tags;
  final String emoji;
  final bool isFeatured;
  bool isFavorite;
  bool isCompleted;

  Workout({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.difficulty,
    required this.durationMinutes,
    required this.caloriesBurn,
    required this.exercises,
    required this.tags,
    required this.emoji,
    this.isFeatured = false,
    this.isFavorite = false,
    this.isCompleted = false,
  });
}

class WorkoutLog {
  final String workoutId;
  final DateTime date;
  final int durationMinutes;
  final int caloriesBurned;

  const WorkoutLog({
    required this.workoutId,
    required this.date,
    required this.durationMinutes,
    required this.caloriesBurned,
  });
}

class FitnessGoal {
  final String title;
  final int current;
  final int target;
  final String unit;
  final String emoji;

  const FitnessGoal({
    required this.title,
    required this.current,
    required this.target,
    required this.unit,
    required this.emoji,
  });

  double get progress => (current / target).clamp(0.0, 1.0);
}
