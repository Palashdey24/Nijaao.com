import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/models/category_model.dart';
import 'package:nijaao_com/app/providers/product_provider.dart';

class CategoryShowcase extends ConsumerWidget {
  const CategoryShowcase({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.contentPadding(context),
        vertical: 48,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 16,
            runSpacing: 12,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Explore Our Categories',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDarkGreen,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'বাছাইকৃত সেরা পণ্য শ্রেণী',
                    style: TextStyle(
                      fontFamily: 'Hind Siliguri',
                      fontSize: 16,
                      color: AppColors.secondaryNaturalGreen,
                    ),
                  ),
                ],
              ),
              TextButton.icon(
                onPressed: () => context.go('/categories'),
                icon: const Icon(Icons.grid_view, size: 18),
                label: const Text('View All Categories'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primaryDarkGreen,
                  textStyle: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          categoriesAsync.when(
            data: (categories) => _buildCategoryGrid(context, categories, ref),
            loading: () => const Center(
              child:
                  CircularProgressIndicator(color: AppColors.primaryDarkGreen),
            ),
            error: (err, _) => Center(
              child: Text('Error loading categories: $err'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid(
      BuildContext context, List<CategoryModel> categories, WidgetRef ref) {
    final isDesktop = ResponsiveHelper.isDesktop(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    int crossAxisCount = 4;
    if (isTablet) crossAxisCount = 2;
    if (!isDesktop && !isTablet) crossAxisCount = 1;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: isDesktop ? 0.9 : 1.2,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final cat = categories[index];
        return Card(
          clipBehavior: Clip.antiAlias,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: AppColors.borderLight),
          ),
          child: InkWell(
            onTap: () {
              ref.read(selectedCategoryFilterProvider.notifier).state = cat.id;
              context.go('/shop?category=${cat.id}');
            },
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Center(
                      child: Image.asset(
                        cat.imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.category_outlined,
                          size: 64,
                          color: AppColors.secondaryNaturalGreen,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    cat.name,
                    style: const TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDarkGreen,
                    ),
                  ),
                  Text(
                    cat.nameBengali,
                    style: const TextStyle(
                      fontFamily: 'Hind Siliguri',
                      fontSize: 13,
                      color: AppColors.secondaryNaturalGreen,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cat.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textMutedGreyGreen,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Text(
                        'Explore Category',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDarkGreen,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 10,
                        color: AppColors.primaryDarkGreen,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
