import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nutrilens_flutter/src/features/dashboard/domain/entities/dashboard_entity.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';



class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(const DashboardState.initial()) {
    on<LoadDashboardData>(_onLoadDashboardData);
    on<RefreshDashboardData>(_onRefreshDashboardData);
    on<UpdateDashboardMetrics>(_onUpdateDashboardMetrics);
  }

  void _onLoadDashboardData(
    LoadDashboardData event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardState.loading());

    try {
      await Future.delayed(const Duration(seconds: 1));
      final dashboardData = DashboardEntity(
        totalCalories: 2000,
        caloriesConsumed: 1500,
        caloriesRemaining: 500,
        proteinGoal: 50,
        proteinConsumed: 35,
        carbsGoal: 250,
        carbsConsumed: 180,
        fatGoal: 65,
        fatConsumed: 45,
        waterIntake: 8,
        steps: 10000,
      );
      emit(DashboardState.loaded(dashboardData));
    } catch (e) {
      emit(DashboardState.error(e.toString()));
    }
  }

  void _onRefreshDashboardData(
    RefreshDashboardData event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardState.loading());

    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final dashboardData = DashboardEntity(
        totalCalories: 2000,
        caloriesConsumed: 1600,
        caloriesRemaining: 400,
        proteinGoal: 50,
        proteinConsumed: 40,
        carbsGoal: 250,
        carbsConsumed: 190,
        fatGoal: 65,
        fatConsumed: 50,
        waterIntake: 9,
        steps: 12000,
      );
      emit(DashboardState.loaded(dashboardData));
    } catch (e) {
      emit(DashboardState.error(e.toString()));
    }
  }

  void _onUpdateDashboardMetrics(
    UpdateDashboardMetrics event,
    Emitter<DashboardState> emit,
  ) {
    emit(DashboardState.loaded(event.dashboardData));
  }
}
