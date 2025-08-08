import 'package:equatable/equatable.dart';

class DashboardEntity extends Equatable {
  final int totalCalories;
  final int caloriesConsumed;
  final int caloriesRemaining;
  final double proteinGoal;
  final double proteinConsumed;
  final double carbsGoal;
  final double carbsConsumed;
  final double fatGoal;
  final double fatConsumed;
  final int waterIntake;
  final int steps;
  final DateTime date;

  const DashboardEntity({
    required this.totalCalories,
    required this.caloriesConsumed,
    required this.caloriesRemaining,
    required this.proteinGoal,
    required this.proteinConsumed,
    required this.carbsGoal,
    required this.carbsConsumed,
    required this.fatGoal,
    required this.fatConsumed,
    required this.waterIntake,
    required this.steps,
    DateTime? date,
  }) : date = date ?? DateTime.now();

  @override
  List<Object?> get props => [
        totalCalories,
        caloriesConsumed,
        caloriesRemaining,
        proteinGoal,
        proteinConsumed,
        carbsGoal,
        carbsConsumed,
        fatGoal,
        fatConsumed,
        waterIntake,
        steps,
        date,
      ];

  DashboardEntity copyWith({
    int? totalCalories,
    int? caloriesConsumed,
    int? caloriesRemaining,
    double? proteinGoal,
    double? proteinConsumed,
    double? carbsGoal,
    double? carbsConsumed,
    double? fatGoal,
    double? fatConsumed,
    int? waterIntake,
    int? steps,
    DateTime? date,
  }) {
    return DashboardEntity(
      totalCalories: totalCalories ?? this.totalCalories,
      caloriesConsumed: caloriesConsumed ?? this.caloriesConsumed,
      caloriesRemaining: caloriesRemaining ?? this.caloriesRemaining,
      proteinGoal: proteinGoal ?? this.proteinGoal,
      proteinConsumed: proteinConsumed ?? this.proteinConsumed,
      carbsGoal: carbsGoal ?? this.carbsGoal,
      carbsConsumed: carbsConsumed ?? this.carbsConsumed,
      fatGoal: fatGoal ?? this.fatGoal,
      fatConsumed: fatConsumed ?? this.fatConsumed,
      waterIntake: waterIntake ?? this.waterIntake,
      steps: steps ?? this.steps,
      date: date ?? this.date,
    );
  }

  double get proteinPercentage => (proteinConsumed / proteinGoal) * 100;
  double get carbsPercentage => (carbsConsumed / carbsGoal) * 100;
  double get fatPercentage => (fatConsumed / fatGoal) * 100;
}
