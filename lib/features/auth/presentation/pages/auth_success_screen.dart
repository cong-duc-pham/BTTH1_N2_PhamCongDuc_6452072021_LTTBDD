import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ui_login/features/auth/auth_dependencies.dart';
import 'package:ui_login/features/auth/presentation/controllers/auth_controller.dart';
import 'package:ui_login/features/auth/presentation/pages/login_screen.dart';

import '../../../../theme/app_colors.dart';
import '../../../../widgets/custom_button.dart';

class AuthSuccessScreen extends StatefulWidget {
  final String title;
  final String message;

  const AuthSuccessScreen({
    super.key,
    required this.title,
    required this.message,
  });

  @override
  State<AuthSuccessScreen> createState() => _AuthSuccessScreenState();
}

class _AuthSuccessScreenState extends State<AuthSuccessScreen> {
  late final AuthController _authController;

  @override
  void initState() {
    super.initState();
    _authController = AuthDependencies.createController();
  }

  @override
  void dispose() {
    _authController.dispose();
    super.dispose();
  }

  Future<void> _backToLogin() async {
    await _authController.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 96,
              ),
              const SizedBox(height: 24),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.message,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: AppColors.textLight,
                ),
              ),
              const SizedBox(height: 40),
              CustomButton(
                text: 'BACK TO LOGIN',
                onPressed: _backToLogin,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
