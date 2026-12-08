import 'package:flutter/material.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';

class BrandValuesSection extends StatelessWidget {
  const BrandValuesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Container(
      color: AppColors.backgroundIvory,
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.contentPadding(context),
        vertical: 48,
      ),
      child: Column(
        children: [
          const Text(
            'More Than Just Products',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkGreen,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'আমাদের প্রতিটি পণ্যের পেছনে রয়েছে নিষ্ঠা ও সততা',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Hind Siliguri',
              fontSize: 16,
              color: AppColors.secondaryNaturalGreen,
            ),
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              if (isDesktop) {
                return Row(
                  children: [
                    Expanded(
                      child: _buildValueCard(
                        icon: Icons.verified_user_outlined,
                        title: 'Thoughtfully Selected',
                        titleBengali: 'বাছাইকৃত গুণমান',
                        description:
                            'We source directly from prime origins, ensuring pure quality from farm to kitchen.',
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildValueCard(
                        icon: Icons.eco_outlined,
                        title: 'Quality-Focused',
                        titleBengali: 'বিশুদ্ধতার নিশ্চয়তা',
                        description:
                            'Unadulterated cold-pressed extraction with no artificial color, flavor, or preservatives.',
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildValueCard(
                        icon: Icons.shopping_basket_outlined,
                        title: 'Everyday Essentials',
                        titleBengali: 'দৈনন্দিন নিত্যপণ্য',
                        description:
                            'Carefully curated healthy food staples to nourish your family every single day.',
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildValueCard(
                        icon: Icons.support_agent_outlined,
                        title: 'Customer First',
                        titleBengali: 'গ্রাহক সেবা',
                        description:
                            'Dedicated support and fast, reliable home delivery across Bangladesh.',
                      ),
                    ),
                  ],
                );
              } else {
                return Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    SizedBox(
                      width: constraints.maxWidth > 500
                          ? (constraints.maxWidth - 16) / 2
                          : constraints.maxWidth,
                      child: _buildValueCard(
                        icon: Icons.verified_user_outlined,
                        title: 'Thoughtfully Selected',
                        titleBengali: 'বাছাইকৃত গুণমান',
                        description:
                            'We source directly from prime origins, ensuring pure quality from farm to kitchen.',
                      ),
                    ),
                    SizedBox(
                      width: constraints.maxWidth > 500
                          ? (constraints.maxWidth - 16) / 2
                          : constraints.maxWidth,
                      child: _buildValueCard(
                        icon: Icons.eco_outlined,
                        title: 'Quality-Focused',
                        titleBengali: 'বিশুদ্ধতার নিশ্চয়তা',
                        description:
                            'Unadulterated cold-pressed extraction with no artificial color, flavor, or preservatives.',
                      ),
                    ),
                    SizedBox(
                      width: constraints.maxWidth > 500
                          ? (constraints.maxWidth - 16) / 2
                          : constraints.maxWidth,
                      child: _buildValueCard(
                        icon: Icons.shopping_basket_outlined,
                        title: 'Everyday Essentials',
                        titleBengali: 'দৈনন্দিন নিত্যপণ্য',
                        description:
                            'Carefully curated healthy food staples to nourish your family every single day.',
                      ),
                    ),
                    SizedBox(
                      width: constraints.maxWidth > 500
                          ? (constraints.maxWidth - 16) / 2
                          : constraints.maxWidth,
                      child: _buildValueCard(
                        icon: Icons.support_agent_outlined,
                        title: 'Customer First',
                        titleBengali: 'গ্রাহক সেবা',
                        description:
                            'Dedicated support and fast, reliable home delivery across Bangladesh.',
                      ),
                    ),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildValueCard({
    required IconData icon,
    required String title,
    required String titleBengali,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.primaryDarkGreen.withOpacity(0.08),
            child: Icon(icon, color: AppColors.primaryDarkGreen, size: 28),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkGreen,
            ),
          ),
          Text(
            titleBengali,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Hind Siliguri',
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.secondaryNaturalGreen,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textMutedGreyGreen,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
