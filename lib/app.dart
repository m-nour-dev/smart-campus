import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';

import 'features/authentication/presentation/manager/auth_cubit.dart';
import 'features/authentication/presentation/pages/login_page.dart';
import 'features/authentication/presentation/pages/signup_page.dart';
import 'panels/admin/presentation/pages/admin_page.dart';
import 'panels/user/presentation/pages/user_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Smart Campus',
        theme: AppTheme.darkTheme,

        initialRoute: AppRoutes.login,

        routes: {
          AppRoutes.login: (_) => const LoginPage(),
          AppRoutes.signup: (_) => const SignupPage(),
          AppRoutes.admin: (_) => const AdminPage(),
          AppRoutes.user: (_) => const UserPage(),
        },
      ),
    );
  }
}
