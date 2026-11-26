import 'package:flutter/material.dart';
import 'package:flutter_application/services/auth_service.dart';

import 'edit_profil_page.dart';
import 'welcome_page.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({
    super.key,
    required this.onOpenLayanan,
    required this.onOpenPesanan,
  });

  final VoidCallback onOpenLayanan;
  final VoidCallback onOpenPesanan;

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  static const Color primaryColor = Color(0xFF6554F0);
  static const Color lightPurple = Color(0xFFEEEAFF);
  static const Color darkColor = Color(0xFF171D2D);
  static const Color subtitleColor = Color(0xFF8A9BB8);

  String userName = 'Memuat...';
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    final user = await AuthService.getCurrentUser();
    if (!mounted) return;
    setState(() {
      userName = user?['name'] ?? 'Pengguna';
      userEmail = user?['email'] ?? '';
    });
  }

  Widget menuItem({
    required String title,
    required VoidCallback onTap,
    Color textColor = darkColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFF0F2F6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 17),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: subtitleColor,
          size: 21,
        ),
        onTap: onTap,
      ),
    );
  }

  void logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Keluar'),
          content: const Text('Apakah kamu yakin ingin keluar dari akun?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                await AuthService.logout();
                if (!context.mounted) return;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const WelcomePage()),
                  (route) => false,
                );
              },
              child: const Text('Keluar', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final String initial =
        userName.isNotEmpty ? userName.trim()[0].toUpperCase() : '?';

    return SafeArea(
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFF3F3F5))),
            ),
            child: const Center(
              child: Text(
                'Profil Pengguna',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          // Isi profil
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 20),
              child: Column(
                children: [
                  const SizedBox(height: 1),

                  // Avatar
                  Container(
                    width: 83,
                    height: 83,
                    decoration: const BoxDecoration(
                      color: lightPurple,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        initial,
                        style: const TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w400,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 13),

                  // Nama pengguna
                  Text(
                    userName,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: darkColor,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    userEmail,
                    style: const TextStyle(fontSize: 11, color: subtitleColor),
                  ),

                  const SizedBox(height: 21),

                  // Informasi akun
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1EEFF),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: const Color(0xFFE9E3FF)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Satu akun, dua peran',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: darkColor,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Pencari jasa & Penyedia jasa',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 17),

                  // Menu profil
                  menuItem(
                    title: 'Edit profil',
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfilPage(),
                        ),
                      );
                      _loadUserProfile();
                    },
                  ),
                  menuItem(title: 'Layanan saya', onTap: widget.onOpenLayanan),

                  menuItem(title: 'Pesanan saya', onTap: widget.onOpenPesanan),

                  menuItem(
                    title: 'Keluar',
                    textColor: Colors.red,
                    onTap: () => logout(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}