import 'package:flutter/material.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';

class FAQPage extends StatelessWidget {
  const FAQPage({super.key});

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
                vertical: 40,
              ),
              child: const Column(
                children: [
                  Text(
                    'Frequently Asked Questions (FAQ)',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'সাধারণ জিজ্ঞাসা ও প্রশ্নাবলী',
                    style: TextStyle(
                      fontFamily: 'Hind Siliguri',
                      fontSize: 16,
                      color: AppColors.goldLight,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.contentPadding(context),
                vertical: 40,
              ),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 800),
                child: const Column(
                  children: [
                    _FAQItem(
                      question: 'How are Nijaao oils extracted?',
                      answer:
                          'Nijaao oils are extracted using traditional slow wood-press (কাঠঘানি) machines at low temperatures. This ensures maximum nutritional retention, pungent aroma, and zero chemical residue.',
                    ),
                    _FAQItem(
                      question:
                          'Is your Sundarban honey 100% natural and wild?',
                      answer:
                          'Yes, our honey is collected directly from natural wild hives in the Sundarban mangroves by trusted traditional harvesters (mowals). It is raw, unheated, and unfiltered.',
                    ),
                    _FAQItem(
                      question: 'How long does delivery take?',
                      answer:
                          'Orders in Chattogram/Patiya are delivered within 1-2 days. Nationwide deliveries across Bangladesh take 2-4 working days via reputable courier services.',
                    ),
                    _FAQItem(
                      question: 'Do you offer Cash on Delivery?',
                      answer:
                          'Yes, Cash on Delivery (ক্যাশ অন ডেলিভারি) is available nationwide across Bangladesh.',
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

class _FAQItem extends StatelessWidget {
  final String question;
  final String answer;

  const _FAQItem({required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: AppColors.primaryDarkGreen),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(answer, style: const TextStyle(height: 1.5)),
          ),
        ],
      ),
    );
  }
}
