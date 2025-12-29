import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:smart_campus/features/map/presentation/pages/map_page.dart';
import 'package:smart_campus/features/profile/presentation/pages/profile_page.dart';

import 'package:smart_campus/features/reports/data/services/report_service.dart';
import 'package:smart_campus/features/reports/presentation/manager/reports_cubit.dart';
import 'package:smart_campus/features/reports/presentation/pages/create_report_page.dart';
import 'package:smart_campus/panels/user/presentation/manager/user_cubit.dart';

import 'package:smart_campus/panels/user/presentation/tabs/favorites_tab.dart';
import 'package:smart_campus/panels/user/presentation/tabs/home_tab.dart';
import 'package:smart_campus/panels/user/presentation/widgets/user_bottom_nav_bar.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ReportsCubit(ReportService())),

        BlocProvider(create: (_) => UserCubit()..loadUserData()),
      ],
      child: Scaffold(
        extendBody: true,

        floatingActionButton: Container(
          height: 68,
          width: 68,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.45),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: FloatingActionButton(
            backgroundColor: const Color(0xFF2F80ED),
            elevation: 0,
            shape: const CircleBorder(),
            child: const Icon(Icons.add, size: 32, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreateReportPage()),
              );
            },
          ),
        ),

        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

        /// 🔻 Bottom Navigation
        bottomNavigationBar: UserBottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() => _currentIndex = index);
          },
        ),

        body: SafeArea(
          child: IndexedStack(
            index: _currentIndex,
            children: [
              HomeTab(),
              MapPage(),
              FavoritesTab(),
              ProfilePage(
                onOpenFavorites: () {
                  setState(() => _currentIndex = 2); // 2 = Favorites
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
