import 'package:flutter/material.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';

class OurStoryPage extends StatelessWidget {
  const OurStoryPage({super.key});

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
              width: double.infinity,
              color: AppColors.primaryDarkGreen,
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.contentPadding(context),
                vertical: 48,
              ),
              child: const Column(
                children: [
                  Text(
                    'Our Story — The Journey of Nijaao',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'নিজাও—নিউ আইডেন্টিটি জার্নি: আল অ্যাকসেস ইন ওয়ান',
                    style: TextStyle(
                      fontFamily: 'Hind Siliguri',
                      fontSize: 18,
                      color: AppColors.goldLight,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.contentPadding(context),
                vertical: 48,
              ),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 850),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'New Identity Journey — All Access in One',
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDarkGreen,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Nijaao (নিজাও) was founded on a singular belief: that good things take time, and that pure, unadulterated food staples should be easily accessible to every household. In a market crowded with synthetic additives, artificially preserved oils, and chemical food colors, Nijaao stands for authenticity and natural nutrition.',
                      style: TextStyle(
                          fontSize: 16,
                          height: 1.6,
                          color: AppColors.textCharcoal),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'আমাদের অঙ্গীকার ও যাত্রা',
                      style: TextStyle(
                        fontFamily: 'Hind Siliguri',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondaryNaturalGreen,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'আমরা অত্যন্ত যত্ন সহকারে সেরা মানের দেশি সরষে থেকে ঐতিহ্যবাহী কাঠঘানিতে ভাঙা তেল, সূর্যমুখী তেল, সুন্দরবনের প্রাকৃতিক চাকের খাঁটি মধু এবং খাঁটি মসলা প্রস্তুত করি। পটিয়া, চট্টগ্রামের নিজস্ব শোরুম থেকে দেশব্যাপী প্রতিটি পরিবারে প্রাকৃতিক পুষ্টি পৌঁছে দিতে আমরা প্রতিশ্রুতিবদ্ধ।',
                      style: TextStyle(
                        fontFamily: 'Hind Siliguri',
                        fontSize: 16,
                        height: 1.6,
                        color: AppColors.textCharcoal,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceCard,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.warmGoldAccent),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quality Products for a Better Tomorrow',
                            style: TextStyle(
                              fontFamily: 'Playfair Display',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Tagline: ${AppConstants.tagline}',
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppColors.secondaryNaturalGreen),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'We invite you to experience the natural aroma, authentic flavor, and wholesome goodness of Nijaao products in your kitchen.',
                            style: TextStyle(fontSize: 14, height: 1.5),
                          ),
                        ],
                      ),
                    ),
                  ],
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
