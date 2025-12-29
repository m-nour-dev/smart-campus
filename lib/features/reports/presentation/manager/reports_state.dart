part of 'reports_cubit.dart';

abstract class ReportsState {}

class ReportsLoading extends ReportsState {}

class ReportsLoaded extends ReportsState {
  final List<ReportModel> reports;         
  final Set<String> favoriteIds;           

  ReportsLoaded(this.reports, this.favoriteIds);
}

class ReportsError extends ReportsState {
  final String message;
  ReportsError(this.message);
}