import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';
import 'package:nijaao_com/app/core/constants/asset_constants.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Container(
      width: double.infinity,
      color: AppColors.surfaceCard,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AssetConstants.pageBackground,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.contentPadding(context),
              vertical: isDesktop ? 72 : 40,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (isDesktop) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 6,
                        child: _buildHeroTextContent(context, alignLeft: true),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        flex: 5,
                        child: _buildHeroVisual(context),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildHeroVisual(context),
                      const SizedBox(height: 32),
                      _buildHeroTextContent(context, alignLeft: false),
                    ],
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroTextContent(BuildContext context,
      {required bool alignLeft}) {
    return Column(
      crossAxisAlignment:
          alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.warmGoldAccent.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.warmGoldAccent, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.nature,
                size: 16,
                color: AppColors.primaryDarkGreen,
              ),
              const SizedBox(width: 6),
              Text(
                AppConstants.campaignPhrase.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  color: AppColors.primaryDarkGreen,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Good Things. Naturally.',
          textAlign: TextAlign.start,
          style: TextStyle(
            fontFamily: 'Playfair Display',
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDarkGreen,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'ভালো জিনিস, প্রাকৃতিক উপায়ে।',
          style: TextStyle(
            fontFamily: 'Hind Siliguri',
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: AppColors.secondaryNaturalGreen,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Discover thoughtfully selected wood-pressed oils, unadulterated ground spices, pure wild honey, and daily kitchen essentials for your home.',
          textAlign: alignLeft ? TextAlign.left : TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            height: 1.6,
            color: AppColors.textCharcoal,
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          alignment: alignLeft ? WrapAlignment.start : WrapAlignment.center,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryDarkGreen,
                foregroundColor: AppColors.textWhite,
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                elevation: 2,
              ),
              onPressed: () => context.go('/shop'),
              icon: const Icon(Icons.arrow_forward),
              label: const Text(
                'Explore Products',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryDarkGreen,
                side: const BorderSide(
                    color: AppColors.primaryDarkGreen, width: 2),
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
              ),
              onPressed: () => context.go('/our-story'),
              icon: const Icon(Icons.menu_book),
              label: const Text(
                'Our Story',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroVisual(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDarkGreen.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          color: AppColors.surfaceWhite,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                AssetConstants.productSample1,
                height: 240,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.nature_people,
                  size: 100,
                  color: AppColors.primaryDarkGreen,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.backgroundIvory,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.verified,
                        color: AppColors.secondaryNaturalGreen, size: 20),
                    SizedBox(width: 8),
                    Text(
                      '100% Pure, Chemical-Free & Carefully Sourced',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDarkGreen,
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
