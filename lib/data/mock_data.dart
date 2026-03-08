import '../models/workout_model.dart';

class MockData {
  static final List<Workout> workouts = [
    Workout(
      id: 'w1', emoji: '🔥', title: 'Morning HIIT Blast',
      description: 'High-intensity intervals to kickstart your metabolism and burn maximum calories in minimal time.',
      category: WorkoutCategory.hiit, difficulty: Difficulty.intermediate,
      durationMinutes: 30, caloriesBurn: 380, isFeatured: true,
      tags: ['morning', 'fat burn', 'no equipment'],
      exercises: [
        const Exercise(name: 'Jumping Jacks', sets: 3, durationSeconds: 45),
        const Exercise(name: 'Burpees', sets: 4, reps: 10),
        const Exercise(name: 'Mountain Climbers', sets: 3, durationSeconds: 40),
        const Exercise(name: 'High Knees', sets: 3, durationSeconds: 45),
        const Exercise(name: 'Jump Squats', sets: 3, reps: 15),
        const Exercise(name: 'Plank Hold', sets: 3, durationSeconds: 30),
      ],
    ),
    Workout(
      id: 'w2', emoji: '💪', title: 'Upper Body Power',
      description: 'Build serious upper body strength with compound movements targeting chest, back, and arms.',
      category: WorkoutCategory.strength, difficulty: Difficulty.advanced,
      durationMinutes: 50, caloriesBurn: 320, isFeatured: true,
      tags: ['upper body', 'weights', 'muscle building'],
      exercises: [
        const Exercise(name: 'Bench Press', sets: 4, reps: 8, notes: '75% 1RM'),
        const Exercise(name: 'Pull-Ups', sets: 4, reps: 8),
        const Exercise(name: 'Overhead Press', sets: 3, reps: 10),
        const Exercise(name: 'Bent-Over Rows', sets: 4, reps: 10),
        const Exercise(name: 'Dumbbell Curls', sets: 3, reps: 12),
        const Exercise(name: 'Tricep Dips', sets: 3, reps: 15),
      ],
    ),
    Workout(
      id: 'w3', emoji: '🏃', title: '5K Run Training',
      description: 'Progressive cardio session combining jogging intervals to build your running endurance.',
      category: WorkoutCategory.cardio, difficulty: Difficulty.beginner,
      durationMinutes: 45, caloriesBurn: 420, isFavorite: true,
      tags: ['running', 'cardio', 'endurance', 'outdoor'],
      exercises: [
        const Exercise(name: 'Light Jog Warm-Up', sets: 1, durationSeconds: 300),
        const Exercise(name: 'Run Interval', sets: 5, durationSeconds: 180),
        const Exercise(name: 'Walk Recovery', sets: 5, durationSeconds: 90),
        const Exercise(name: 'Cool Down Walk', sets: 1, durationSeconds: 300),
      ],
    ),
    Workout(
      id: 'w4', emoji: '🧘', title: 'Morning Flow Yoga',
      description: 'Gentle morning yoga flow to increase flexibility, reduce stress, and energize for the day.',
      category: WorkoutCategory.yoga, difficulty: Difficulty.beginner,
      durationMinutes: 25, caloriesBurn: 130, isFeatured: true, isFavorite: true,
      tags: ['yoga', 'morning', 'flexibility', 'stress relief'],
      exercises: [
        const Exercise(name: 'Cat-Cow Stretch', sets: 1, durationSeconds: 120),
        const Exercise(name: 'Downward Dog', sets: 1, durationSeconds: 60),
        const Exercise(name: 'Warrior I', sets: 2, durationSeconds: 60),
        const Exercise(name: 'Warrior II', sets: 2, durationSeconds: 60),
        const Exercise(name: 'Triangle Pose', sets: 2, durationSeconds: 45),
        const Exercise(name: 'Seated Forward Fold', sets: 1, durationSeconds: 90),
        const Exercise(name: 'Savasana', sets: 1, durationSeconds: 180),
      ],
    ),
    Workout(
      id: 'w5', emoji: '🦵', title: 'Leg Day Destroyer',
      description: 'Comprehensive lower body workout targeting quads, hamstrings, glutes, and calves.',
      category: WorkoutCategory.strength, difficulty: Difficulty.intermediate,
      durationMinutes: 55, caloriesBurn: 400, isFavorite: true,
      tags: ['legs', 'squats', 'glutes', 'weights'],
      exercises: [
        const Exercise(name: 'Back Squat', sets: 4, reps: 8),
        const Exercise(name: 'Romanian Deadlift', sets: 4, reps: 10),
        const Exercise(name: 'Leg Press', sets: 3, reps: 12),
        const Exercise(name: 'Walking Lunges', sets: 3, reps: 20),
        const Exercise(name: 'Leg Curl', sets: 3, reps: 12),
        const Exercise(name: 'Calf Raises', sets: 4, reps: 20),
      ],
    ),
    Workout(
      id: 'w6', emoji: '🤸', title: 'Full Body Stretch',
      description: 'Complete stretching routine to improve mobility, prevent injury, and aid muscle recovery.',
      category: WorkoutCategory.flexibility, difficulty: Difficulty.beginner,
      durationMinutes: 20, caloriesBurn: 80,
      tags: ['stretching', 'recovery', 'flexibility', 'cool down'],
      exercises: [
        const Exercise(name: 'Neck Rolls', sets: 1, durationSeconds: 60),
        const Exercise(name: 'Shoulder Cross Stretch', sets: 2, durationSeconds: 30),
        const Exercise(name: 'Hip Flexor Stretch', sets: 2, durationSeconds: 45),
        const Exercise(name: 'Hamstring Stretch', sets: 2, durationSeconds: 45),
        const Exercise(name: 'Quad Stretch', sets: 2, durationSeconds: 30),
        const Exercise(name: 'Spinal Twist', sets: 2, durationSeconds: 45),
      ],
    ),
    Workout(
      id: 'w7', emoji: '⚡', title: 'Tabata Challenge',
      description: '20 seconds on, 10 seconds off. Four minutes of pure intensity that will push your limits.',
      category: WorkoutCategory.hiit, difficulty: Difficulty.advanced,
      durationMinutes: 30, caloriesBurn: 350, isFeatured: true,
      tags: ['tabata', 'intense', 'fat loss', 'no equipment'],
      exercises: [
        const Exercise(name: 'Squat Jumps', sets: 8, durationSeconds: 20, notes: '10s rest'),
        const Exercise(name: 'Push-Up Variations', sets: 8, durationSeconds: 20, notes: '10s rest'),
        const Exercise(name: 'Sprint in Place', sets: 8, durationSeconds: 20, notes: '10s rest'),
        const Exercise(name: 'Alternating Lunges', sets: 8, durationSeconds: 20, notes: '10s rest'),
      ],
    ),
    Workout(
      id: 'w8', emoji: '🏊', title: 'Core Crusher',
      description: 'Targeted ab and core workout to build a strong, stable midsection and improve posture.',
      category: WorkoutCategory.strength, difficulty: Difficulty.intermediate,
      durationMinutes: 25, caloriesBurn: 200, isFavorite: true,
      tags: ['core', 'abs', 'no equipment', 'planks'],
      exercises: [
        const Exercise(name: 'Plank', sets: 3, durationSeconds: 60),
        const Exercise(name: 'Crunches', sets: 3, reps: 20),
        const Exercise(name: 'Leg Raises', sets: 3, reps: 15),
        const Exercise(name: 'Russian Twists', sets: 3, reps: 24),
        const Exercise(name: 'Bicycle Crunches', sets: 3, reps: 30),
        const Exercise(name: 'Dead Bug', sets: 3, reps: 10),
      ],
    ),
    Workout(
      id: 'w9', emoji: '🚴', title: 'Cycling Endurance',
      description: 'Steady-state cardio session on a stationary or outdoor bike to build aerobic base.',
      category: WorkoutCategory.cardio, difficulty: Difficulty.beginner,
      durationMinutes: 40, caloriesBurn: 360,
      tags: ['cycling', 'cardio', 'endurance', 'low impact'],
      exercises: [
        const Exercise(name: 'Warm-Up Cycling', sets: 1, durationSeconds: 300),
        const Exercise(name: 'Moderate Pace', sets: 1, durationSeconds: 1200),
        const Exercise(name: 'Sprint Interval', sets: 4, durationSeconds: 60),
        const Exercise(name: 'Recovery Pace', sets: 4, durationSeconds: 120),
        const Exercise(name: 'Cool Down', sets: 1, durationSeconds: 300),
      ],
    ),
    Workout(
      id: 'w10', emoji: '🏋️', title: 'Power Clean Program',
      description: 'Olympic lifting compound movements for explosive power, strength, and athletic performance.',
      category: WorkoutCategory.strength, difficulty: Difficulty.advanced,
      durationMinutes: 60, caloriesBurn: 450,
      tags: ['olympic lifting', 'power', 'advanced', 'weights'],
      exercises: [
        const Exercise(name: 'Power Clean', sets: 5, reps: 3),
        const Exercise(name: 'Front Squat', sets: 4, reps: 5),
        const Exercise(name: 'Push Press', sets: 4, reps: 5),
        const Exercise(name: 'Deadlift', sets: 4, reps: 4),
        const Exercise(name: 'Box Jumps', sets: 3, reps: 8),
      ],
    ),
  ];

  static final List<WorkoutLog> workoutLogs = [
    WorkoutLog(workoutId: 'w1', date: DateTime.now().subtract(const Duration(days: 1)), durationMinutes: 30, caloriesBurned: 375),
    WorkoutLog(workoutId: 'w3', date: DateTime.now().subtract(const Duration(days: 2)), durationMinutes: 45, caloriesBurned: 420),
    WorkoutLog(workoutId: 'w4', date: DateTime.now().subtract(const Duration(days: 3)), durationMinutes: 25, caloriesBurned: 130),
    WorkoutLog(workoutId: 'w5', date: DateTime.now().subtract(const Duration(days: 5)), durationMinutes: 55, caloriesBurned: 410),
    WorkoutLog(workoutId: 'w2', date: DateTime.now().subtract(const Duration(days: 6)), durationMinutes: 50, caloriesBurned: 315),
    WorkoutLog(workoutId: 'w8', date: DateTime.now().subtract(const Duration(days: 8)), durationMinutes: 25, caloriesBurned: 198),
    WorkoutLog(workoutId: 'w7', date: DateTime.now().subtract(const Duration(days: 10)), durationMinutes: 30, caloriesBurned: 348),
  ];

  static final List<FitnessGoal> goals = [
    const FitnessGoal(title: 'Weekly Workouts', current: 4, target: 5, unit: 'sessions', emoji: '🎯'),
    const FitnessGoal(title: 'Calories Burned', current: 1998, target: 2500, unit: 'kcal', emoji: '🔥'),
    const FitnessGoal(title: 'Active Minutes', current: 210, target: 300, unit: 'min', emoji: '⏱️'),
    const FitnessGoal(title: 'Streak', current: 5, target: 7, unit: 'days', emoji: '⚡'),
  ];

  static List<Workout> get featured => workouts.where((w) => w.isFeatured).toList();
  static List<Workout> get favorites => workouts.where((w) => w.isFavorite).toList();
  static List<Workout> byCategory(WorkoutCategory cat) => workouts.where((w) => w.category == cat).toList();

  static const List<WorkoutCategory> allCategories = [
    WorkoutCategory.cardio,
    WorkoutCategory.strength,
    WorkoutCategory.hiit,
    WorkoutCategory.yoga,
    WorkoutCategory.flexibility,
    WorkoutCategory.sports,
  ];

  static int get totalCaloriesThisWeek =>
      workoutLogs.where((l) => l.date.isAfter(DateTime.now().subtract(const Duration(days: 7)))).fold(0, (sum, l) => sum + l.caloriesBurned);

  static int get totalWorkoutsThisWeek =>
      workoutLogs.where((l) => l.date.isAfter(DateTime.now().subtract(const Duration(days: 7)))).length;

  static List<double> get weeklyCalories {
    final now = DateTime.now();
    return List.generate(7, (i) {
      final day = now.subtract(Duration(days: 6 - i));
      return workoutLogs
          .where((l) => l.date.year == day.year && l.date.month == day.month && l.date.day == day.day)
          .fold<double>(0, (sum, l) => sum + l.caloriesBurned);
    });
  }
}
