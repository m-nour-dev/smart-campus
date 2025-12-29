import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_campus/features/reports/presentation/pages/create_report_page.dart';

import 'package:smart_campus/features/reports/presentation/widgets/report_filter_chips.dart';
import 'package:smart_campus/features/reports/presentation/widgets/report_list.dart';
import 'package:smart_campus/features/reports/presentation/widgets/report_search_field.dart';
import 'package:smart_campus/panels/user/presentation/widgets/user_home_header.dart';

import 'package:smart_campus/panels/user/presentation/manager/user_cubit.dart';
import 'package:smart_campus/panels/user/presentation/manager/user_state.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          String role = 'user';
          if (state is UserLoaded) role = state.role;

          final isAdmin = role == 'admin';

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              UserHomeHeader(role: role),

              const SizedBox(height: 16),

              if (isAdmin) ...[
                _AdminBroadcastButton(
  onTap: () {
    Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => const CreateReportPage(isBroadcast: true),
  ),
);
  },
),
                const SizedBox(height: 16),
              ],

              const ReportSearchField(),
              const SizedBox(height: 16),
              const ReportFilterChips(),
              const SizedBox(height: 20),
              const ReportList(),
            ],
          );
        },
      ),
    );
  }
}

class _AdminBroadcastButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AdminBroadcastButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: const Icon(Icons.campaign, color: Colors.white),
        label: const Text(
          "Acil Duyuru Yayınla",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE53935),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}