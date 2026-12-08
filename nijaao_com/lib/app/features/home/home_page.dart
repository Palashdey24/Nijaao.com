import 'package:flutter/material.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/brand_values.dart';
import 'package:nijaao_com/app/features/home/widgets/category_showcase.dart';
import 'package:nijaao_com/app/features/home/widgets/customer_favourites.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/home/widgets/hero_section.dart';
import 'package:nijaao_com/app/features/home/widgets/newsletter_section.dart';
import 'package:nijaao_com/app/features/home/widgets/promotional_banner.dart';
import 'package:nijaao_com/app/features/home/widgets/store_location_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MobileNavigationDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AnnouncementBar(),
            HeaderNavigation(),
            HeroSection(),
            CategoryShowcase(),
            CustomerFavouritesSection(),
            PromotionalBanner(),
            BrandValuesSection(),
            StoreLocationSection(),
            NewsletterSection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}
