import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';
import 'package:nijaao_com/app/core/constants/asset_constants.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';

class PromotionalBanner extends StatelessWidget {
  const PromotionalBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Container(
      width: double.infinity,
      color: AppColors.primaryDarkGreen,
      child: Stack(
        children: [
          Positioned(
            right: -50,
            bottom: -50,
            child: Opacity(
              opacity: 0.08,
              child: const Icon(
                Icons.nature,
                size: 350,
                color: AppColors.warmGoldAccent,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.contentPadding(context),
              vertical: 48,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (isDesktop) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 6,
                        child: _buildBannerContent(context),
                      ),
                      const SizedBox(width: 32),
                      Expanded(
                        flex: 4,
                        child: _buildBannerVisual(),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildBannerContent(context),
                      const SizedBox(height: 24),
                      _buildBannerVisual(),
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

  Widget _buildBannerContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star, color: AppColors.warmGoldAccent, size: 16),
            const SizedBox(width: 8),
            Text(
              AppConstants.campaignPhrase.toUpperCase(),
              style: const TextStyle(
                color: AppColors.warmGoldAccent,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Good Things Take Time',
          style: TextStyle(
            fontFamily: 'Playfair Display',
            fontSize: 38,
            fontWeight: FontWeight.bold,
            color: AppColors.textWhite,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'ভালো জিনিসের প্রস্তুতিতে সময় লাগে — বিশুদ্ধতার প্রতিটি ফোঁটায় আস্থা।',
          style: TextStyle(
            fontFamily: 'Hind Siliguri',
            fontSize: 18,
            color: AppColors.goldLight,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Thoughtfully selected essentials for your everyday kitchen. From slow wood-pressed mustard oils to sun-dried natural ground spices and wild Sundarban honey.',
          style: TextStyle(
            fontSize: 15,
            color: AppColors.borderLight,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 28),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.warmGoldAccent,
            foregroundColor: AppColors.primaryDarkGreen,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
          onPressed: () => context.go('/shop'),
          icon: const Icon(Icons.arrow_forward),
          label: const Text(
            'Discover Our Products',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBannerVisual() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.secondaryNaturalGreen.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.warmGoldAccent.withOpacity(0.4)),
      ),
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Image.asset(
          AssetConstants.productSample3,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(
            Icons.nature_people,
            size: 80,
            color: AppColors.warmGoldAccent,
          ),
        ),
      ),
    );
  }
}
