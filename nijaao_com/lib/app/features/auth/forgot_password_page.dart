import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/providers/auth_provider.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _isSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleReset() async {
    if (_emailController.text.trim().isEmpty) return;

    setState(() => _isLoading = true);
    await ref
        .read(authNotifierProvider.notifier)
        .sendPasswordReset(_emailController.text.trim());
    setState(() {
      _isLoading = false;
      _isSent = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MobileNavigationDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AnnouncementBar(),
            const HeaderNavigation(),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.contentPadding(context),
                vertical: 48,
              ),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 480),
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Reset Password',
                        style: TextStyle(
                          fontFamily: 'Playfair Display',
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDarkGreen,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Enter your registered email address below to receive password reset instructions.',
                        style: TextStyle(color: AppColors.textMutedGreyGreen),
                      ),
                      const SizedBox(height: 24),
                      if (_isSent)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.stockGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.stockGreen),
                          ),
                          child: const Text(
                            'Password reset email sent! Check your inbox for instructions.',
                            style: TextStyle(
                                color: AppColors.stockGreen,
                                fontWeight: FontWeight.bold),
                          ),
                        )
                      else ...[
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'Email Address',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryDarkGreen,
                              foregroundColor: AppColors.textWhite,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            onPressed: _isLoading ? null : _handleReset,
                            child: _isLoading
                                ? const CircularProgressIndicator(
                                    color: AppColors.textWhite)
                                : const Text('Send Reset Link'),
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      Center(
                        child: TextButton(
                          onPressed: () => context.push('/login'),
                          child: const Text('Return to Sign In'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const FooterSection(),
          ],
        ),
      ),
    );
  }
}
