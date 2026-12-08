import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/repositories/newsletter_repository.dart';

final newsletterRepoProvider = Provider((ref) => NewsletterRepository());

class NewsletterSection extends ConsumerStatefulWidget {
  const NewsletterSection({super.key});

  @override
  ConsumerState<NewsletterSection> createState() => _NewsletterSectionState();
}

class _NewsletterSectionState extends ConsumerState<NewsletterSection> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _isSubscribed = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleSubscribe() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final repo = ref.read(newsletterRepoProvider);
    final success = await repo.subscribeEmail(_emailController.text);

    setState(() {
      _isLoading = false;
      if (success) {
        _isSubscribed = true;
        _emailController.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryDarkGreen,
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.contentPadding(context),
        vertical: 48,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 700),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AppColors.secondaryNaturalGreen.withOpacity(0.3),
            borderRadius: BorderRadius.circular(16),
            border:
                Border.all(color: AppColors.warmGoldAccent.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.mark_email_read_outlined,
                color: AppColors.warmGoldAccent,
                size: 36,
              ),
              const SizedBox(height: 12),
              const Text(
                'Stay Connected With Nijaao',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Playfair Display',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textWhite,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'নিয়মিত অফার ও নতুন আমদানির তথ্য পেতে সাবস্ক্রাইব করুন',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Hind Siliguri',
                  fontSize: 14,
                  color: AppColors.goldLight,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Subscribe to receive seasonal harvesting notices, wood-pressing updates, and exclusive customer discounts directly in your inbox.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.borderLight,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
              if (_isSubscribed)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.warmGoldAccent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle,
                          color: AppColors.primaryDarkGreen),
                      SizedBox(width: 8),
                      Text(
                        'Thank you for subscribing to Nijaao Newsletter!',
                        style: TextStyle(
                          color: AppColors.primaryDarkGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Form(
                  key: _formKey,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'Enter your email address...',
                            prefixIcon: Icon(Icons.email,
                                color: AppColors.primaryDarkGreen),
                            fillColor: AppColors.surfaceWhite,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your email';
                            }
                            if (!value.contains('@') || !value.contains('.')) {
                              return 'Please enter a valid email address';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.warmGoldAccent,
                          foregroundColor: AppColors.primaryDarkGreen,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 18),
                        ),
                        onPressed: _isLoading ? null : _handleSubscribe,
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.primaryDarkGreen,
                                ),
                              )
                            : const Text(
                                'Subscribe',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
