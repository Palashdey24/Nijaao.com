import 'package:flutter/material.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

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
                    'Privacy Policy',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Privacy Policy for Nijaao (নিজাও)',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryDarkGreen),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'At Nijaao, we value customer privacy and security. This Privacy Policy outlines how your personal information is collected, used, and protected when you place an order or interact with our website.',
                      style: TextStyle(height: 1.6),
                    ),
                    SizedBox(height: 16),
                    Text(
                      '1. Information We Collect:\nWhen you place an order, we collect your name, phone number, delivery address, and email address solely for order processing and delivery fulfillment.',
                      style: TextStyle(height: 1.6),
                    ),
                    SizedBox(height: 16),
                    Text(
                      '2. Data Security:\nYour personal information is stored securely and never sold, leased, or shared with third parties, except for trusted courier partners responsible for delivering your package.',
                      style: TextStyle(height: 1.6),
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
