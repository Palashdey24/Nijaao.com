import 'package:flutter/material.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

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
                    'Terms & Conditions',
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
                      'Terms and Conditions',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryDarkGreen),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Welcome to Nijaao. By accessing or purchasing from our website, you agree to comply with our terms of service and pricing policies.',
                      style: TextStyle(height: 1.6),
                    ),
                    SizedBox(height: 16),
                    Text(
                      '1. Product Prices & Information:\nPrices for our products are listed in Bangladeshi Taka (৳). While we strive for accuracy, prices and stock availability are subject to change based on harvesting seasons and raw material availability.',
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
