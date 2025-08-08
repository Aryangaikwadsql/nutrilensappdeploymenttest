import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'nutrition_event.dart';
part 'nutrition_state.dart';

class NutritionBloc extends Bloc<NutritionEvent, NutritionState> {
  NutritionBloc() : super(const NutritionInitial()) {
    on<LoadNutritionData>(_onLoadNutritionData);
  }

  Future<void> _onLoadNutritionData(
    LoadNutritionData event,
    Emitter<NutritionState> emit,
  ) async {
    emit(const NutritionLoading());
    await Future.delayed(const Duration(seconds: 1));
    
    final mockData = {
      'calories': 1200,
      'protein': 85,
      'carbs': 150,
      'fat': 40,
      'meals': [],
    };
    
    emit(NutritionLoaded(mockData));
  }
}
