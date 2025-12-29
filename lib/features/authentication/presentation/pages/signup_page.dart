import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:smart_campus/features/authentication/presentation/manager/auth_cubit.dart';
import 'package:smart_campus/features/authentication/presentation/manager/auth_state.dart';
import 'package:smart_campus/features/authentication/presentation/widgets/custom_input_decoration.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  static final _nameController = TextEditingController();
  static final _emailController = TextEditingController();
  static final _departmentController = TextEditingController();
  static final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }

          if (state is AuthSuccess && state.role == 'signup_success') {
            Navigator.pop(context);
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Kayıt Ol',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),

                TextField(
                  controller: _nameController,
                  decoration: customInputDecoration(
                    label: 'Ad Soyad',
                    context: context,
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: _emailController,
                  decoration: customInputDecoration(
                    label: 'E-posta',
                    context: context,
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: _departmentController,
                  decoration: customInputDecoration(
                    label: 'Birim',
                    context: context,
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: customInputDecoration(
                    label: 'Şifre',
                    context: context,
                    suffixIcon: const Icon(Icons.visibility_off),
                  ),
                ),

                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () {
                    context.read<AuthCubit>().signup(
                      name: _nameController.text.trim(),
                      email: _emailController.text.trim(),
                      department: _departmentController.text.trim(),
                      password: _passwordController.text.trim(),
                    );
                  },
                  child: const Text('Hesap Oluştur'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
