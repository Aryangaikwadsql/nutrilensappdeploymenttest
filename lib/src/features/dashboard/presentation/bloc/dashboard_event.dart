part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

class LoadDashboardData extends DashboardEvent {
  const LoadDashboardData();
}

class RefreshDashboardData extends DashboardEvent {
  const RefreshDashboardData();
}

class UpdateDashboardMetrics extends DashboardEvent {
  final DashboardEntity dashboardData;

  const UpdateDashboardMetrics(this.dashboardData);

  @override
  List<Object> get props => [dashboardData];
}
