part of 'dashboard_bloc.dart';

class DashboardState extends Equatable {
  final DashboardStatus status;
  final DashboardEntity? dashboardData;
  final String? error;

  const DashboardState._({
    required this.status,
    this.dashboardData,
    this.error,
  });

  const DashboardState.initial() : this._(status: DashboardStatus.initial);

  const DashboardState.loading() : this._(status: DashboardStatus.loading);

  const DashboardState.loaded(DashboardEntity data)
      : this._(status: DashboardStatus.loaded, dashboardData: data);

  const DashboardState.error(String message)
      : this._(status: DashboardStatus.error, error: message);

  @override
  List<Object?> get props => [status, dashboardData, error];
}

enum DashboardStatus {
  initial,
  loading,
  loaded,
  error,
}
