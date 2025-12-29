abstract class CreateReportState {}

class CreateReportInitial extends CreateReportState {}

class CreateReportLoading extends CreateReportState {}

class CreateReportSuccess extends CreateReportState {}

class CreateReportFailure extends CreateReportState {
  final String message;
  CreateReportFailure(this.message);
}

class CreateReportCategoryChanged extends CreateReportState {}

class CreateReportImagesUpdated extends CreateReportState {}

class CreateReportLocationUpdated extends CreateReportState {}
