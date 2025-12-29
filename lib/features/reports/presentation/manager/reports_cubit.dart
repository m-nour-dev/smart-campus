import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/report_model.dart';
import '../../data/services/report_service.dart';

part 'reports_state.dart';

enum ReportFilter { all, open, processing, closed }

class ReportsCubit extends Cubit<ReportsState> {
  final ReportService reportService;
  StreamSubscription? _subscription;

  List<ReportModel> _allReports = [];
  ReportFilter currentFilter = ReportFilter.all;
  String? selectedCategory;

  final Set<String> _favoriteIds = {};

  ReportsCubit(this.reportService) : super(ReportsLoading()) {
    _listenToReports();
  }

  void _listenToReports() {
    _subscription = reportService.getReportsStream().listen((reports) {
      _allReports = reports;
      _applyFilters();
    });
  }

  void changeFilter(ReportFilter filter) {
    currentFilter = filter;
    _applyFilters();
  }

  void changeCategory(String? category) {
    selectedCategory = category;
    _applyFilters();
  }

  void _applyFilters() {
    List<ReportModel> filtered = _allReports;

    if (currentFilter != ReportFilter.all) {
      filtered = filtered.where((r) => r.status == currentFilter.name).toList();
    }

    if (selectedCategory != null && selectedCategory!.isNotEmpty) {
      filtered = filtered.where((r) => r.category == selectedCategory).toList();
    }

    filtered.sort((a, b) {
      final aPriority = (a.isFromAdmin || a.isEmergency) ? 1 : 0;
      final bPriority = (b.isFromAdmin || b.isEmergency) ? 1 : 0;

      if (aPriority != bPriority) return bPriority.compareTo(aPriority);
      return b.createdAt.toDate().compareTo(a.createdAt.toDate());
    });

    emit(ReportsLoaded(filtered, _favoriteIds));
  }

  // ---------- Favorites ----------
  bool isFavorite(String reportId) => _favoriteIds.contains(reportId);

  void toggleFavorite(ReportModel report) {
    if (_favoriteIds.contains(report.id)) {
      _favoriteIds.remove(report.id);
    } else {
      _favoriteIds.add(report.id);
    }
    _reEmitCurrent();
  }

  void removeFavoriteById(String reportId) {
    _favoriteIds.remove(reportId);
    _reEmitCurrent();
  }

  List<ReportModel> get favorites {
    final favs = _allReports.where((r) => _favoriteIds.contains(r.id)).toList();
    favs.sort((a, b) => b.createdAt.toDate().compareTo(a.createdAt.toDate()));
    return favs;
  }

  void _reEmitCurrent() {
    final s = state;
    if (s is ReportsLoaded) {
      emit(ReportsLoaded(s.reports, _favoriteIds));
    } else {
      _applyFilters();
    }
  }

  Future<void> updateReportStatus({
    required String reportId,
    required String newStatus,
  }) async {
    try {
      await reportService.updateReportStatus(reportId, newStatus);
    } catch (e) {}
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}