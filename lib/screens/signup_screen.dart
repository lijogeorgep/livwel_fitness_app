import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/primary_button.dart';
import 'main_nav_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;

  void _signup() {
    setState(() => _loading = true);
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() => _loading = false);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainNavScreen()),
      );
    });
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text,
            style: AppTheme.body(11.5,
                    color: AppColors.textSecondary, weight: FontWeight.w700)
                .copyWith(letterSpacing: 1)),
      );

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('CREATE ACCOUNT', style: AppTheme.display(32)),
              const SizedBox(height: 6),
              Text('Join LIVWEL and start your transformation today.',
                  style: AppTheme.body(14, color: AppColors.textSecondary)),
              const SizedBox(height: 28),
              _label('FULL NAME'),
              TextField(
                controller: _nameCtrl,
                style: AppTheme.body(14),
                decoration: const InputDecoration(
                  hintText: 'Your full name',
                  prefixIcon: Icon(Icons.person_outline_rounded,
                      color: AppColors.textSecondary, size: 20),
                ),
              ),
              const SizedBox(height: 18),
              _label('EMAIL'),
              TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                style: AppTheme.body(14),
                decoration: const InputDecoration(
                  hintText: 'you@example.com',
                  prefixIcon: Icon(Icons.mail_outline_rounded,
                      color: AppColors.textSecondary, size: 20),
                ),
              ),
              const SizedBox(height: 18),
              _label('PASSWORD'),
              TextField(
                controller: _passCtrl,
                obscureText: true,
                style: AppTheme.body(14),
                decoration: const InputDecoration(
                  hintText: 'Create a password',
                  prefixIcon: Icon(Icons.lock_outline_rounded,
                      color: AppColors.textSecondary, size: 20),
                ),
              ),
              const SizedBox(height: 28),
              PrimaryButton(
                label: 'CREATE ACCOUNT',
                isLoading: _loading,
                onPressed: _signup,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
