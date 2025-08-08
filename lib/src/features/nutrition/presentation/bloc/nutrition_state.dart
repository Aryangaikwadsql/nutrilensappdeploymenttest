part of 'nutrition_bloc.dart';

abstract class NutritionState extends Equatable {
  const NutritionState();

  @override
  List<Object> get props => [];
}

class NutritionInitial extends NutritionState {
  const NutritionInitial();
}

class NutritionLoading extends NutritionState {
  const NutritionLoading();
}

class NutritionLoaded extends NutritionState {
  final Map<String, dynamic> data;

  const NutritionLoaded(this.data);

  @override
  List<Object> get props => [data];
}
