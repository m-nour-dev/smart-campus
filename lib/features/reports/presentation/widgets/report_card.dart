import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_campus/features/reports/presentation/pages/report_details_page.dart';
import 'package:smart_campus/features/reports/presentation/manager/reports_cubit.dart';
import 'package:smart_campus/panels/user/presentation/manager/user_cubit.dart';
import 'package:smart_campus/panels/user/presentation/manager/user_state.dart';
import '../../data/models/report_model.dart';

class ReportCard extends StatelessWidget {
  final ReportModel report;

  const ReportCard({super.key, required this.report});

  Color _categoryColor() {
    switch (report.category) {
      case 'Sağlık':
        return Colors.redAccent;
      case 'Çevre':
        return Colors.green;
      case 'Güvenlik':
        return Colors.blueGrey;
      case 'Kayıp-Buluntu':
        return Colors.orange;
      case 'Teknik Arıza':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _categoryIcon() {
    switch (report.category) {
      case 'Sağlık':
        return Icons.local_hospital;
      case 'Çevre':
        return Icons.eco;
      case 'Güvenlik':
        return Icons.shield;
      case 'Kayıp-Buluntu':
        return Icons.attach_money;
      case 'Teknik Arıza':
        return Icons.build;
      default:
        return Icons.info_outline;
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'open':
        return Colors.redAccent;
      case 'processing':
        return Colors.orange;
      case 'closed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _timeAgo() {
    final diff = DateTime.now().difference(report.createdAt.toDate());
    if (diff.inMinutes < 60) return '${diff.inMinutes} dakika önce';
    if (diff.inHours < 24) return '${diff.inHours} saat önce';
    return '${diff.inDays} gün önce';
  }

  String _statusLabelTr(String status) {
    switch (status) {
      case 'open':
        return 'Açık';
      case 'processing':
        return 'İşleniyor';
      case 'closed':
        return 'Kapalı';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _categoryColor();

    final reportsCubit = context.watch<ReportsCubit>();
    final isFavorite = reportsCubit.isFavorite(report.id);

    final userState = context.watch<UserCubit>().state;
    final role = (userState is UserLoaded) ? userState.role : 'user';
    final isAdmin = role == 'admin';

    final isPriority = report.isFromAdmin || report.isEmergency;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1F24),
        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: isPriority ? Colors.redAccent : Colors.white10,
          width: isPriority ? 1.6 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ICON
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(_categoryIcon(), color: color, size: 22),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            report.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        if (isPriority && !isAdmin)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.redAccent.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: Colors.redAccent.withOpacity(0.4),
                              ),
                            ),
                            child: const Text(
                              "ADMIN",
                              style: TextStyle(
                                color: Colors.redAccent,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 4),
                    Text(
                      report.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              /// ✅ Admin: Dropdown
              if (isAdmin) ...[
                _AdminStatusDropdown(
                  currentStatus: report.status,
                  onChanged: (newStatus) {
                    if (newStatus == null || newStatus == report.status) return;
                    context.read<ReportsCubit>().updateReportStatus(
                          reportId: report.id,
                          newStatus: newStatus,
                        );
                  },
                ),
                const SizedBox(width: 6),
              ] else ...[
                IconButton(
                  onPressed: () {
                    context.read<ReportsCubit>().toggleFavorite(report);
                  },
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.redAccent : Colors.grey,
                    size: 22,
                  ),
                ),
              ],

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _statusColor(report.status).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _statusLabelTr(report.status),
                  style: TextStyle(
                    color: _statusColor(report.status),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Text(
                _timeAgo(),
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(width: 6),
              const Text("•", style: TextStyle(color: Colors.grey)),
              const SizedBox(width: 6),
              Text(
                report.category,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReportDetailsPage(report: report),
                    ),
                  );
                },
                child: const Text(
                  "Detaylar",
                  style: TextStyle(color: Color(0xFF4DA3FF)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AdminStatusDropdown extends StatelessWidget {
  final String currentStatus;
  final ValueChanged<String?> onChanged;

  const _AdminStatusDropdown({
    required this.currentStatus,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: "Durumu Değiştir",
      onSelected: (val) => onChanged(val),
      itemBuilder: (context) => const [
        PopupMenuItem(value: 'open', child: Text('Açık')),
        PopupMenuItem(value: 'processing', child: Text('İşleniyor')),
        PopupMenuItem(value: 'closed', child: Text('Kapalı')),
      ],
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: const Icon(Icons.more_vert, color: Colors.white70, size: 20),
      ),
    );
  }
}