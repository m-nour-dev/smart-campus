import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_campus/features/reports/presentation/manager/reports_cubit.dart';
import 'package:smart_campus/features/reports/presentation/pages/report_search_page.dart';
import 'package:smart_campus/panels/user/presentation/manager/user_cubit.dart';

class ReportSearchField extends StatefulWidget {
  const ReportSearchField({super.key});

  @override
  State<ReportSearchField> createState() => _ReportSearchFieldState();
}

class _ReportSearchFieldState extends State<ReportSearchField> {
  final _controller = TextEditingController();

  void _goToSearch(String q) {
    final query = q.trim();
    if (query.isEmpty) return;

    final reportsCubit = context.read<ReportsCubit>();
    final userCubit = context.read<UserCubit>();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider.value(value: reportsCubit),
            BlocProvider.value(value: userCubit),
          ],
          child: ReportSearchPage(initialQuery: query),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1F24),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.white54),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _controller,
              style: const TextStyle(color: Colors.white),
              textInputAction: TextInputAction.search,
              onSubmitted: _goToSearch,
              decoration: const InputDecoration(
                hintText: "Ara...",
                hintStyle: TextStyle(color: Colors.white38),
                border: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            onPressed: () => _goToSearch(_controller.text),
            icon: const Icon(Icons.arrow_forward, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}