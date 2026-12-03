import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/booking_models.dart';

class LoginAccountScreen extends StatefulWidget {
  final bool isLoggedIn;
  final bool isAdmin;
  final String userName;
  final String userEmail;
  final List<AppUser> registeredUsers;
  final Function(String name, String email, bool isAdmin) onAuthSuccess;
  final VoidCallback onLogout;

  const LoginAccountScreen({
    super.key,
    required this.isLoggedIn,
    required this.isAdmin,
    required this.userName,
    required this.userEmail,
    required this.registeredUsers,
    required this.onAuthSuccess,
    required this.onLogout,
  });

  @override
  State<LoginAccountScreen> createState() => _LoginAccountScreenState();
}

class _LoginAccountScreenState extends State<LoginAccountScreen> {
  final _emailController = TextEditingController(text: 'budi.santoso@corporate.id');
  final _passwordController = TextEditingController(text: 'password123');
  bool _obscurePassword = true;
  String? _loginError;

  void _handleLogin() {
    final emailInput = _emailController.text.trim().toLowerCase();
    final passInput = _passwordController.text.trim();

    final matchedIndex = widget.registeredUsers.indexWhere(
      (u) => u.email.toLowerCase() == emailInput && u.password == passInput,
    );

    if (matchedIndex != -1) {
      final user = widget.registeredUsers[matchedIndex];
      widget.onAuthSuccess(user.name, user.email, user.isAdmin);
      Navigator.pop(context);
    } else {
      setState(() {
        _loginError = 'Email atau kata sandi tidak sesuai dengan akun terdaftar.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.isLoggedIn ? 'Profil Akun' : 'Masuk Akun')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: widget.isLoggedIn
            ? Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.cardWhite,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 34,
                          backgroundColor: widget.isAdmin ? AppColors.darkSurface : AppColors.softGoldBg,
                          child: Icon(
                            widget.isAdmin ? Icons.admin_panel_settings_rounded : Icons.person_rounded,
                            size: 36,
                            color: widget.isAdmin ? AppColors.primaryGold : AppColors.primaryGoldDark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(widget.userName, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                        Text(widget.userEmail, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: widget.isAdmin ? AppColors.darkSurface : AppColors.softGoldBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            widget.isAdmin ? 'Administrator Sistem' : 'Member Corporate Terverifikasi',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: widget.isAdmin ? AppColors.primaryGold : AppColors.primaryGoldDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        widget.onLogout();
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Keluar dari Akun', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              )
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Selamat Datang Kembali', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    const Text(
                      'Masuk menggunakan akun terdaftar atau akun yang dibuat oleh Admin.',
                      style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                    ),
                    if (_loginError != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.dangerRed.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _loginError!,
                          style: const TextStyle(color: AppColors.dangerRed, fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    TextField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'Kata Sandi',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(_obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryGold,
                          foregroundColor: AppColors.textPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Masuk', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 8),
                    const Text(
                      'Login Cepat Akun Terdaftar (Tersinkronisasi dengan Admin):',
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 10),
                    ...widget.registeredUsers.map((u) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              widget.onAuthSuccess(u.name, u.email, u.isAdmin);
                              Navigator.pop(context);
                            },
                            style: OutlinedButton.styleFrom(
                              backgroundColor: u.isAdmin ? AppColors.darkSurface : AppColors.cardWhite,
                              foregroundColor: u.isAdmin ? AppColors.primaryGold : AppColors.textPrimary,
                              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            icon: Icon(u.isAdmin ? Icons.admin_panel_settings : Icons.person_outline, size: 18),
                            label: Text(
                              '${u.name} (${u.isAdmin ? "Admin" : "User"}) • ${u.email}',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
      ),
    );
  }
}