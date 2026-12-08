import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/providers/product_provider.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';

class CategoryPage extends ConsumerWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);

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
                vertical: 36,
              ),
              child: const Column(
                children: [
                  Text(
                    'Product Categories',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'আমাদের বিশেষায়িত পণ্য ক্যাটাগরি ক্যাটালগ',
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
              child: categoriesAsync.when(
                data: (categories) => GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: ResponsiveHelper.isDesktop(context) ? 2 : 1,
                    crossAxisSpacing: 24,
                    mainAxisSpacing: 24,
                    childAspectRatio: ResponsiveHelper.isDesktop(context) ? 1.8 : 1.3,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceWhite,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderLight),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryDarkGreen.withOpacity(0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: Image.asset(
                              cat.imageUrl,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.category,
                                size: 64,
                                color: AppColors.secondaryNaturalGreen,
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            flex: 6,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  cat.name,
                                  style: const TextStyle(
                                    fontFamily: 'Playfair Display',
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryDarkGreen,
                                  ),
                                ),
                                Text(
                                  cat.nameBengali,
                                  style: const TextStyle(
                                    fontFamily: 'Hind Siliguri',
                                    fontSize: 15,
                                    color: AppColors.secondaryNaturalGreen,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  cat.description,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textMutedGreyGreen,
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primaryDarkGreen,
                                    foregroundColor: AppColors.textWhite,
                                  ),
                                  onPressed: () {
                                    ref
                                        .read(selectedCategoryFilterProvider.notifier)
                                        .state = cat.id;
                                    context.go('/shop?category=${cat.id}');
                                  },
                                  icon: const Icon(Icons.arrow_forward, size: 16),
                                  label: const Text('Browse Category'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                loading: () => const Center(
                  child: CircularProgressIndicator(color: AppColors.primaryDarkGreen),
                ),
                error: (err, _) => Center(child: Text('Error: $err')),
              ),
            ),
            const FooterSection(),
          ],
        ),
      ),
    );
  }
}
