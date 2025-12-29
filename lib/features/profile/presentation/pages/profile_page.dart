import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:smart_campus/panels/user/presentation/manager/user_cubit.dart';
import 'package:smart_campus/panels/user/presentation/manager/user_state.dart';

class ProfilePage extends StatefulWidget {
  final VoidCallback onOpenFavorites;

  const ProfilePage({
    super.key,
    required this.onOpenFavorites,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool adminNotifications = true;
  bool myReportsNotifications = true;
  bool usersNotifications = false;

  @override
  void initState() {
    super.initState();
    context.read<UserCubit>().loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E1621),
      appBar: AppBar(
        title: const Text("Profil"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          if (state is UserLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is UserError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.redAccent),
              ),
            );
          }

          if (state is UserLoaded) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _profileHeader(
                  name: state.name,
                  email: state.email,
                  role: state.role,
                  department: state.department,
                ),

                const SizedBox(height: 20),
                _sectionTitle("Bildirim Ayarları"),

                const SizedBox(height: 10),
                _switchTile(
                  title: "Admin Bildirimleri",
                  subtitle: "Admin tarafından gönderilen bildirimler",
                  value: adminNotifications,
                  onChanged: (v) => setState(() => adminNotifications = v),
                ),
                _switchTile(
                  title: "Kendi Bildirimlerim",
                  subtitle: "Oluşturduğum raporlarla ilgili bildirimler",
                  value: myReportsNotifications,
                  onChanged: (v) => setState(() => myReportsNotifications = v),
                ),
                _switchTile(
                  title: "Kullanıcı Bildirimleri",
                  subtitle: "Diğer kullanıcı bildirimleri",
                  value: usersNotifications,
                  onChanged: (v) => setState(() => usersNotifications = v),
                ),

                const SizedBox(height: 24),
                _sectionTitle("Takip Ettiklerim"),

                const SizedBox(height: 12),

                /// ❤️ Takip Ettiklerim → Favorites TAB
                _actionButton(
                  icon: Icons.favorite,
                  title: "Takip Ettiklerim",
                  onTap: widget.onOpenFavorites, // ✅ CALLBACK
                ),

                const SizedBox(height: 12),
                _logoutButton(context),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  // ---------------- UI Components ----------------

  Widget _profileHeader({
    required String name,
    required String email,
    required String role,
    required String department,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2433),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 42,
            backgroundColor: Color(0xFF263449),
            child: Icon(Icons.person, size: 44, color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Text(
            name.isEmpty ? "İsimsiz Kullanıcı" : name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(email, style: const TextStyle(color: Colors.white60)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _infoChip("Rol", role)),
              const SizedBox(width: 10),
              Expanded(child: _infoChip("Birim", department)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoChip(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0E1621),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            value.isEmpty ? "-" : value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _switchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1F24),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.blue,
        title: Text(title, style: const TextStyle(color: Colors.white)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white60)),
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1F24),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                 ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white38),
          ],
        ),
      ),
    );
  }

  Widget _logoutButton(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () async {
        await FirebaseAuth.instance.signOut();
        Navigator.of(context)
            .pushNamedAndRemoveUntil('/login', (route) => false);
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.redAccent.withOpacity(0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.redAccent),
        ),
        child: const Row(
          children: [
            Icon(Icons.logout, color: Colors.redAccent),
            SizedBox(width: 12),
            Text(
              "Logout",
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}