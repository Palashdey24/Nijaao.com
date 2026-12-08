import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:url_launcher/url_launcher.dart';

class StoreLocationSection extends StatelessWidget {
  const StoreLocationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Container(
      color: AppColors.surfaceWhite,
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.contentPadding(context),
        vertical: 48,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight, width: 1.5),
        ),
        padding: const EdgeInsets.all(32),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (isDesktop) {
              return Row(
                children: [
                  Expanded(flex: 6, child: _buildAddressInfo(context)),
                  const SizedBox(width: 32),
                  Expanded(flex: 5, child: _buildFacebookCard(context)),
                ],
              );
            } else {
              return Column(
                children: [
                  _buildAddressInfo(context),
                  const SizedBox(height: 32),
                  _buildFacebookCard(context),
                ],
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildAddressInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primaryDarkGreen,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.storefront,
                  color: AppColors.warmGoldAccent, size: 24),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Visit Our Outlet',
                  style: TextStyle(
                    fontFamily: 'Playfair Display',
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDarkGreen,
                  ),
                ),
                Text(
                  'আমাদের শোরুম ও দোকান ঠিকানা',
                  style: TextStyle(
                    fontFamily: 'Hind Siliguri',
                    fontSize: 14,
                    color: AppColors.secondaryNaturalGreen,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Row(
                children: [
                  Icon(Icons.location_on, color: AppColors.saleRed, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Store Address (ঠিকানা):',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDarkGreen,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                AppConstants.storeAddressBengali,
                style: TextStyle(
                  fontFamily: 'Hind Siliguri',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textCharcoal,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 4),
              Text(
                AppConstants.storeAddressEnglish,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textMutedGreyGreen,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryDarkGreen,
            foregroundColor: AppColors.textWhite,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
          onPressed: () => context.go('/contact'),
          icon: const Icon(Icons.mail_outline),
          label: const Text('Contact Us For Directions'),
        ),
      ],
    );
  }

  Widget _buildFacebookCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Color(0xFF1877F2),
                  shape: BoxShape.circle,
                ),
                child:
                    const Icon(Icons.facebook, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Connect on Facebook',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDarkGreen,
                    ),
                  ),
                  Text(
                    'ফেসবুক পেজে সরাসরি যুক্ত থাকুন',
                    style: TextStyle(
                      fontFamily: 'Hind Siliguri',
                      fontSize: 12,
                      color: AppColors.secondaryNaturalGreen,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Get real-time updates on fresh arrivals, wood-pressing schedules, and special household bundles directly on our official Facebook page.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textMutedGreyGreen,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF1877F2),
                side: const BorderSide(color: Color(0xFF1877F2), width: 1.5),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () async {
                final Uri uri = Uri.parse(AppConstants.facebookUrl);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              icon: const Icon(Icons.open_in_new, size: 18),
              label: const Text(
                'Visit Facebook Page',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
